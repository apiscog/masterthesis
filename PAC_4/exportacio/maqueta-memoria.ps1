param(
    [Parameter(Mandatory)] [string] $Docx,
    [string] $PdfDeControl
)

$ErrorActionPreference = 'Stop'
$docxPath = (Resolve-Path -LiteralPath $Docx).Path
$word = New-Object -ComObject Word.Application
$document = $null

function Move-DocumentBlockBefore($document, [int] $start, [int] $end, [int] $before) {
    $originalEnd = $document.Content.End
    $document.Range($before, $before).FormattedText =
        $document.Range($start, $end).FormattedText
    $shift = $document.Content.End - $originalEnd
    $null = $document.Range(($start + $shift), ($end + $shift)).Delete()
}

try {
    $word.Visible = $false
    $word.DisplayAlerts = 0
    $document = $word.Documents.Open($docxPath)
    $headingStyle = $document.Styles.Item(-2).NameLocal
    $chapterPattern = '^(?<number>[0-9]+)\t(?<title>.+)$'

    $abstract = $null
    $thanks = $null
    $chapters = @()
    $bibliography = $null
    foreach ($paragraph in $document.Paragraphs) {
        $label = $paragraph.Range.Text.Trim()
        if ($label -eq 'Resum' -and -not $abstract) { $abstract = $paragraph }
        if ($paragraph.Style.NameLocal -ne $headingStyle) { continue }
        if ($label -eq 'Agraïments') { $thanks = $paragraph }
        if ($label -eq 'Bibliografia') { $bibliography = $paragraph }
        if ($label -match $chapterPattern) {
            $chapters += [pscustomobject]@{
                Number = $Matches.number
                Title = $Matches.title
                Paragraph = $paragraph
            }
        }
    }
    if (-not $abstract -or -not $thanks -or -not $bibliography -or -not $chapters.Count) {
        throw 'Falten els elements de la memòria generada per Pandoc.'
    }

    $thanksStart = $thanks.Range.Start
    $thanksEnd = $chapters[0].Paragraph.Range.Start
    $abstractStart = $abstract.Range.Start
    if ($abstractStart -ge $thanksStart) { throw 'El document ja ha estat maquetat.' }
    Move-DocumentBlockBefore $document $thanksStart $thanksEnd $abstractStart

    $annexStart = $null
    foreach ($paragraph in $document.Paragraphs) {
        if ($paragraph.Style.NameLocal -ne $headingStyle) { continue }
        $label = $paragraph.Range.Text.Trim()
        if ($null -eq $annexStart -and $label -match '^Annex [IVXLCDM]+\.') {
            $annexStart = $paragraph.Range.Start
        }
        if ($label -eq 'Bibliografia') {
            if ($null -ne $annexStart) {
                # Pandoc situa la bibliografia al final després d'aplicar les cites.
                Move-DocumentBlockBefore $document $paragraph.Range.Start $document.Content.End $annexStart
            }
            break
        }
    }

    $sectionStarts = @()
    foreach ($paragraph in $document.Paragraphs) {
        if ($paragraph.Style.NameLocal -ne $headingStyle) { continue }
        $label = $paragraph.Range.Text.Trim()
        if ($label -eq 'Bibliografia' -or $label -match $chapterPattern) {
            $sectionStarts += $paragraph.Range.Start
        }
        if ($label -match '^Annex [IVXLCDM]+\.') {
            $paragraph.Format.PageBreakBefore = -1
        }
    }
    for ($index = $sectionStarts.Count - 1; $index -ge 0; $index--) {
        $start = $sectionStarts[$index]
        $document.Range($start, $start).InsertBreak(2) # wdSectionBreakNextPage
    }
    if ($document.Sections.Count -ne ($chapters.Count + 2)) {
        throw 'La divisió en seccions de Word no coincideix amb els capítols.'
    }

    $normal = $document.Styles.Item(-1)
    $normal.Font.Name = 'Arial'
    $normal.Font.Size = 11
    $normal.ParagraphFormat.LineSpacingRule = 1 # wdLineSpace1pt5
    foreach ($styleId in @(-2, -3, -4)) { # wdStyleHeading1–3
        $style = $document.Styles.Item($styleId)
        $style.Font.Name = 'Arial'
        $style.Font.Color = 0 # wdColorBlack
        $style.Font.Bold = -1
    }
    $margin = $word.CentimetersToPoints(2.6)
    $openingSpace = $word.CentimetersToPoints(2.6)
    $titleSpace = $word.CentimetersToPoints(1)
    $preliminaryHeadings = @('Agraïments', 'Resum', 'Índex', 'Índex de figures', 'Índex de taules')

    foreach ($paragraph in $document.Sections.Item(1).Range.Paragraphs) {
        $label = $paragraph.Range.Text.Trim()
        if ($label -in $preliminaryHeadings) { $paragraph.Format.PageBreakBefore = -1 }
        if ($label -eq 'Agraïments') {
            $paragraph.Range.Font.Size = 24
            $paragraph.Format.SpaceBefore = $openingSpace
        }
    }

    for ($index = 1; $index -le $document.Sections.Count; $index++) {
        $section = $document.Sections.Item($index)
        $setup = $section.PageSetup
        $setup.PaperSize = 7 # wdPaperA4
        $setup.TopMargin = $margin
        $setup.BottomMargin = $margin
        $setup.LeftMargin = $margin
        $setup.RightMargin = $margin
        $setup.DifferentFirstPageHeaderFooter = -1

        $header = $section.Headers.Item(1) # wdHeaderFooterPrimary
        $firstHeader = $section.Headers.Item(2) # wdHeaderFooterFirstPage
        $footer = $section.Footers.Item(1)
        $firstFooter = $section.Footers.Item(2)
        foreach ($part in @($header, $firstHeader, $footer, $firstFooter)) {
            $part.LinkToPrevious = $false
            $part.Range.Text = ''
        }
        $footer.PageNumbers.RestartNumberingAtSection = ($index -eq 1)
        if ($index -eq 1) { $footer.PageNumbers.StartingNumber = 0 }

        if ($index -eq 1 -or $index -eq $document.Sections.Count) {
            $null = $footer.Range.Fields.Add($footer.Range, 33) # wdFieldPage
            $footer.Range.ParagraphFormat.Alignment = 1 # wdAlignParagraphCenter
            if ($index -eq 1) { continue }
        } else {
            $chapter = $chapters[$index - 2]
            $heading = $section.Range.Paragraphs.Item(1)
            if ($heading.Range.Text.Trim() -notmatch $chapterPattern) {
                throw "No s'ha trobat l'obertura del capítol $($chapter.Number)."
            }
            $prefix = "Capítol $($chapter.Number)"
            $start = $heading.Range.Start
            $end = $start + $chapter.Number.Length + 1
            $document.Range($start, $end).Text = $prefix + [char]11 + [char]11
            $heading.Range.Font.Name = 'Arial'
            $heading.Range.Font.Size = 24
            $heading.Range.Font.Bold = -1
            $document.Range($start, ($start + $prefix.Length)).Font.Size = 19
            $heading.Format.SpaceBefore = $openingSpace
            $heading.Format.SpaceAfter = $titleSpace
            $heading.Format.LineSpacingRule = 0 # wdLineSpaceSingle
            $heading.Format.PageBreakBefore = 0

            $header.Range.Text = "`t$prefix. $($chapter.Title)"
            $header.Range.Font.Name = 'Arial'
            $header.Range.Font.Size = 9
            $header.Range.Font.Italic = -1
            $header.Range.ParagraphFormat.Alignment = 0 # wdAlignParagraphLeft
            $header.Range.ParagraphFormat.TabStops.ClearAll()
            $width = $setup.PageWidth - $setup.LeftMargin - $setup.RightMargin
            $null = $header.Range.ParagraphFormat.TabStops.Add($width, 2) # wdAlignTabRight
            $header.Range.ParagraphFormat.Borders.Item(-3).LineStyle = 1 # wdBorderBottom
            $fieldStart = $header.Range.Duplicate
            $fieldStart.Collapse(1) # wdCollapseStart
            $null = $fieldStart.Fields.Add($fieldStart, 33)
        }

        $null = $firstFooter.Range.Fields.Add($firstFooter.Range, 33)
        $firstFooter.Range.ParagraphFormat.Alignment = 1
    }

    $document.Repaginate()
    foreach ($indexField in $document.TablesOfContents) { $indexField.Update() }
    foreach ($indexField in $document.TablesOfFigures) { $indexField.Update() }
    $document.Repaginate()
    foreach ($indexField in $document.TablesOfContents) { $indexField.UpdatePageNumbers() }
    foreach ($indexField in $document.TablesOfFigures) { $indexField.UpdatePageNumbers() }
    $document.Save()
    if ($PdfDeControl) {
        $path = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($PdfDeControl)
        $document.ExportAsFixedFormat($path, 17) # wdExportFormatPDF
    }
    Write-Output "Word: $($chapters.Count) capítols maquetats i camps actualitzats."
} finally {
    if ($document) { $document.Close(0) }
    $word.Quit()
}
