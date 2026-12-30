param(
    [Parameter(Mandatory)] [string] $Docx,
    [Parameter(Mandatory)] [string] $PdfDeControl
)

$ErrorActionPreference = 'Stop'
$docxPath = (Resolve-Path -LiteralPath $Docx).Path
$pdfPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($PdfDeControl)
$word = New-Object -ComObject Word.Application
$document = $null

try {
    $word.Visible = $false
    $word.DisplayAlerts = 0
    $document = $word.Documents.Open($docxPath)

    $page = $document.PageSetup
    $page.PaperSize = 7 # wdPaperA4
    $margin = $word.CentimetersToPoints(2.6)
    $page.TopMargin = $margin
    $page.BottomMargin = $margin
    $page.LeftMargin = $margin
    $page.RightMargin = $margin
    $page.DifferentFirstPageHeaderFooter = -1

    $normal = $document.Styles.Item(-1)
    $normal.Font.Name = 'Arial'
    $normal.Font.Size = 11
    $normal.ParagraphFormat.LineSpacingRule = 1 # wdLineSpace1pt5
    $normal.ParagraphFormat.SpaceAfter = 5.5

    $title = $document.Paragraphs.Item(1)
    $title.Range.Font.Name = 'Arial'
    $title.Range.Font.Size = 20
    $title.Format.SpaceBefore = $word.CentimetersToPoints(6.5)
    $document.Range($title.Range.Start, $document.Paragraphs.Item(3).Range.End).ParagraphFormat.Alignment = 1

    $index = $document.TablesOfContents.Item(1)
    $indexTitle = $document.Paragraphs | Where-Object { $_.Range.Text.Trim() -eq 'Índex' } | Select-Object -First 1
    if (-not $indexTitle) { throw 'No table of contents heading found.' }
    $indexTitle.Format.PageBreakBefore = -1
    $headingStyle = $document.Styles.Item(-2) # wdStyleHeading1
    $headingStyle.Font.Name = 'Arial'
    $headingStyle.Font.Size = 16
    $firstHeading = $document.Paragraphs | Where-Object { $_.Style.NameLocal -eq $headingStyle.NameLocal } | Select-Object -First 1
    if (-not $firstHeading) { throw 'No Heading 1 paragraph found.' }
    $firstHeading.Format.PageBreakBefore = -1

    $footer = $document.Sections.Item(1).Footers.Item(1)
    $footer.Range.ParagraphFormat.Alignment = 1
    $footer.PageNumbers.RestartNumberingAtSection = $true
    $footer.PageNumbers.StartingNumber = 0
    $null = $footer.Range.Fields.Add($footer.Range, 33) # wdFieldPage

    $document.Repaginate()
    $index.Update()
    $document.Repaginate()

    $test = $document.Paragraphs.Item(1).Range.Duplicate
    $test.Collapse(1) # wdCollapseStart
    $test.InsertAfter('PAC4 ')
    if (-not $document.Paragraphs.Item(1).Range.Text.StartsWith('PAC4 ')) {
        throw 'Word edit test failed.'
    }
    $null = $test.Delete()
    $document.Save()
    $document.ExportAsFixedFormat($pdfPath, 17) # wdExportFormatPDF
    Write-Output "Word: $($document.ComputeStatistics(2)) pages, $($document.Tables.Count) table(s), $($document.InlineShapes.Count) figure(s), $($document.OMaths.Count) equation(s), $($document.Hyperlinks.Count) link(s). Edit test passed."
} finally {
    if ($document) { $document.Close(0) }
    $word.Quit()
}
