# PAC4 · Memòria de QueueScope

Termini confirmat per l’estudiant **5 de gener de 2027 a les 23.59 h**.

## Fase 0

La memòria es redacta en català a [main.tex](main.tex) i als fitxers de `capitols/`. XeLaTeX i Biber generen el PDF de referència. El DOCX es genera a partir de la mateixa font amb Pandoc. Els canvis de contingut es fan al LaTeX i es propaguen als dos formats. `figures/` i `bibliografia/` contenen materials font. `out/` conté els fitxers generats. La presentació i el vídeo es prepararan a `defensa/`.

La mostra utilitza paper A4, Arial d’11 punts, interlineat d’1,5 i marges de 2,6 cm al PDF. La portada i els estils són provisionals fins que es puguin contrastar amb la plantilla recomanada de l’aula. Les cites numèriques entre claudàtors i la bibliografia alfabètica mantenen el criteri seguit a la PAC2. La figura de la mostra representa els intervals del cas manual FIFO d’E02 del [registre d’evidències](evidencies/registre.md).

La portada de la memòria pren com a referència la composició centrada de l’exemple de Pablo Fernández Fernández. El logotip prové de la capçalera de la UOC utilitzada a la PAC2. La portada fa constar el termini confirmat com a data de lliurament. Qualsevol avís de llicència es fixarà al tancament, quan se’n confirmi l’abast.

Els preliminars s’obren amb la portada, els agraïments i el resum en català amb l’abstract en anglès. A continuació hi ha l’índex general i els índexs de figures i taules, que es generen a partir dels peus de la memòria.

La pàgina d’agraïments i l’obertura dels capítols prenen com a referència el TFG d’Andrés Pisco Granda. Els capítols s’obren amb el número i el títol en línies separades, seguits del text del capítol. Les pàgines interiors porten una capçalera amb el número de pàgina, el número i el títol del capítol, i una línia horitzontal.

## Índex proposat

| Bloc | Pàgines previstes | Contingut |
|---|---:|---|
| Preliminars | 6 | Portada, fitxa si escau, resum català, abstract, paraules clau i índexs |
| 1. Introducció, objectius i abast | 4 | Problema, exemple de la botiga fictícia, objectius verificables, abast i motivació |
| 2. Marc conceptual i estat de l’art | 10 | Integració de la PAC2 validada al cos de la memòria, amb les cues, les polítiques, les mètriques, la reproduïbilitat, les alternatives i el posicionament de QueueScope |
| 3. Requisits, metodologia i planificació | 6 | Requisits, criteris d’acceptació, cronologia i traçabilitat |
| 4. Disseny i arquitectura | 9 | Responsabilitats, API, motor, persistència i recorregut d’una comparació |
| 5. Implementació del motor i del flux de comparació | 11 | Rellotge virtual, ordre dels esdeveniments, invariants, polítiques, llavor i mètriques |
| 6. Interfície, interpretació i desplegament | 7 | Recorregut web, interpretació de resultats, reproducció de la traça i desplegament |
| 7. Verificació, avaluació i resultats | 10 | Proves de correcció, comparacions controlades i interpretació dels resultats |
| 8. Comportament ètic i global i limitacions | 6 | Síntesi de les decisions i els límits sobre sostenibilitat, responsabilitat social, diversitat i accessibilitat |
| 9. Conclusions i treball futur | 3 | Resposta a cada objectiu, valoració dels impactes i millores prioritzades |
| Bibliografia i annexos | 9 | Referències, exemples JSON de l’API, arrencada local, ús, paràmetres i proves ampliades |

El pressupost és de **81 pàgines totals, amb 66 de cos**. La primera versió del capítol 1 ocupa quatre pàgines. El capítol 2 disposa de fins a deu pàgines per incorporar el contingut validat i adaptar-lo a la maquetació de la memòria. La competència de comportament ètic i global es presenta a la introducció, es vincularà a les decisions i proves dels capítols tècnics i es reprendrà a les conclusions. Cal contrastar aquesta distribució amb la guia oficial de l’aula.

## Integració de la PAC2

L’exemple de Pablo Fernández Fernández incorpora el marc teòric al cos del treball, entre els objectius i la metodologia (índex, pàgina 4 del PDF). Florian Merges situa els antecedents a la introducció, abans dels requisits i del disseny (índex, pàgina 7 del PDF). QueueScope segueix l’ordre introducció, estat de l’art, requisits i disseny, amb un capítol propi per al contingut validat de la PAC2.

| Font de la PAC2 a `PAC_2/sections/` | Destinació al capítol 2 |
|---|---|
| `01-introduccio.tex` i `02-processament-asincron.tex` | Delimitació de la revisió, processament asíncron i cues de treball. La presentació del problema i els objectius són al capítol 1. |
| `03-planificacio.tex` | Polítiques de planificació, criteris d’equitat i taula comparativa de polítiques. |
| `04-metriques.tex` i `05-simulacio.tex` | Criteris d’avaluació, mètriques i condicions de reproduïbilitat. El detall del motor propi és al capítol 5. |
| `06-solucions-existents.tex` | Revisió de cues operatives, automatització i simuladors. Comparació d’alternatives amb la taula de la PAC2 adaptada. |
| `07-posicionament.tex` i `08-conclusions.tex` | Síntesi del buit identificat, aportació de QueueScope i transició als requisits. |

Les cites del capítol 2 remeten a la bibliografia comuna de la memòria. El capítol conserva les dues taules de la PAC2, adaptades a les dimensions de la memòria, i ocupa sis pàgines en el PDF acumulat.

## Generació de la mostra

Executeu les ordres des de `PAC_4`. La prova de conversió fa servir Pandoc 3.15. El Pandoc portàtil es pot executar amb el seu camí complet si no és al `PATH`.

```powershell
latexmk -xelatex -interaction=nonstopmode -halt-on-error -outdir=out mostra.tex
pandoc mostra.tex -f latex -t docx+native_numbering --toc --number-sections --citeproc `
  --bibliography=bibliografia/referencies.bib --csl=bibliografia/elsevier-vancouver.csl `
  --metadata=lang:ca --metadata='toc-title:Índex' `
  --metadata='reference-section-title:Bibliografia de la mostra' -o out/mostra-pac4.docx
$maquetaWord = [scriptblock]::Create((Get-Content -Raw -Encoding utf8 -LiteralPath exportacio/maqueta-mostra.ps1))
& $maquetaWord -Docx out/mostra-pac4.docx -PdfDeControl out/control-word-pac4.pdf
```

L’última ordre aplica les convencions de la mostra en Word, actualitza l’índex, comprova l’edició i exporta un PDF de control. El PDF per al lliurament es genera amb XeLaTeX. Tots dos PDF de la mostra ocupen tres pàgines A4. La prova addicional de conversió de la PAC2 conserva les dues taules de quatre columnes i les 16 entrades bibliogràfiques al DOCX. La maquetació de les taules amples, la numeració de cites múltiples i les figures amb peus llargs requereixen revisió amb el document acumulat.

La figura de planificació del capítol 3 es pot regenerar des de `PAC_4` amb `python figures/planificacio-pac3.py` i Pillow. El registre E09 recull les fonts dels períodes representats.

Per convertir la memòria acumulada amb els tres índexs, executeu des de `PAC_4`:

```powershell
pandoc main.tex -f latex -t docx+native_numbering --toc --lof --lot --number-sections --citeproc `
  --bibliography=bibliografia/referencies.bib --csl=bibliografia/elsevier-vancouver.csl `
  --metadata=lang:ca --metadata='abstract-title:Resum' --metadata='toc-title:Índex' `
  --metadata='lof-title:Índex de figures' --metadata='lot-title:Índex de taules' `
  --metadata='reference-section-title:Bibliografia' -o out/revisio-maquetacio.docx
$maquetaWord = [scriptblock]::Create((Get-Content -Raw -Encoding utf8 -LiteralPath exportacio/maqueta-memoria.ps1))
& $maquetaWord -Docx out/revisio-maquetacio.docx -PdfDeControl out/control-word-maquetacio.pdf
```

L’última ordre col·loca els agraïments abans del resum, aplica les obertures i capçaleres i actualitza els tres índexs en Word. El PDF de control permet revisar la paginació del format editable. El PDF de referència es continua compilant amb XeLaTeX.

Els quatre esquemes del capítol 4 es poden regenerar des de `PAC_4` amb `python figures/arquitectura.py` i Pillow. E11 i E12 en recullen les fonts al repositori de producte.

## Seguiment

| Fase o capítol | Estat | Branca | Evidència o PDF | Observacions de l’estudiant | Commit d’integració | Següent acció |
|---|---|---|---|---|---|---|
| Fase 0 | Aprovat | `main` | `out/mostra.pdf`, `out/mostra-pac4.docx` i E01, E02 i E06 | LaTeX com a font mestra. Autoritzat l’inici del capítol 1. Termini confirmat. | Pendent | Contrastar la plantilla i la guia de l’aula quan estiguin disponibles |
| 1. Introducció, objectius i abast | Integrat | `main` | `out/main.pdf`, O1–O4 i E07 | Autoritzat el pas al capítol següent | `f7ba9dd` | Reprendre els objectius al capítol 3 |
| 2. Marc conceptual i estat de l’art | Integrat | `main` | `out/main.pdf`, `out/revisio-capitol-2.docx` i E08 | Autoritzat el pas al capítol següent | `aecee48` | Reprendre els criteris al capítol 7 |
| 3. Requisits, metodologia i planificació | Integrat | `main` | `out/main.pdf`, `out/revisio-capitol-3.docx`, E09 i E10 | Revisada la cronologia i autoritzat el capítol següent | `aebb988`, `3bf17bf` | Reprendre els requisits a l’avaluació |
| 4. Disseny i arquitectura | Integrat | `main` | `out/main.pdf`, `out/revisio-arquitectura.docx`, E11, E12 i E24 | Afegits el resum de tecnologies i el recorregut d’integració i desplegament | `54753d1`, `fd746a6` | Reprendre la publicació al capítol 6 |
| 5. Implementació del motor i del flux de comparació | Integrat | `main` | `out/main.pdf`, `out/revisio-capitol-5.docx`, E13–E15 | Afegit un exemple i emmarcat el pseudocodi | `fa8c6d3` | Reprendre les decisions del motor a l’avaluació |
| 6. Interfície, interpretació i desplegament | En revisió | `main` | `out/main.pdf`, `out/revisio-publicacio-web.docx`, E05, E12, E16 i E25–E26 | Explicades la publicació amb Vercel, l’execució de l’API a Render i la persistència amb Neon | `be50f2f`, `c31caac`, `fd746a6`, `1f17c80` | Revisar la publicació i completar la comprovació del recorregut públic |
| 7. Verificació, avaluació i resultats | Integrat | `main` | `out/main.pdf`, `out/revisio-capitol-7.docx`, E17–E20 | Autoritzat el pas al capítol següent | `6e08239` | Reprendre els resultats a les conclusions |
| 8. Comportament ètic i global i limitacions | Integrat | `main` | `out/main.pdf`, `out/revisio-capitol-8.docx`, E21 i E22 | Revisat el paràgraf inicial i autoritzat el capítol següent | `33237c9` | Contrastar la còpia consultada de la guia CCEG amb el fitxer de l’aula |
| 9. Conclusions i treball futur | Integrat | `main` | `out/main.pdf`, `out/revisio-capitol-9.docx` i E23 | | `4d4ff53` | Revisar les referències creuades al tancament |
| Preliminars i maquetació | Integrat | `main` | `out/main.pdf`, `out/revisio-maquetacio.docx` | Afegits els agraïments i el format d’obertura i capçalera dels capítols segons el TFG d’Andrés | `197f14d`, `e0c5a96` | Revisar la paginació al tancament |
| Annex I. Exemples JSON de l’API | En revisió | `main` | `out/main.pdf`, `out/revisio-maquetacio.docx`, E18 i E27 | Enllaç des de l’apartat d’operacions de l’API | | Revisar els exemples i les referències |
| Memòria DOCX | Pendent | Pendent | | | | Actualitzar camps i revisar en Word |
| Memòria PDF | Pendent | Pendent | | | | Compilar i comprovar el recompte final |
| Presentació PPTX | Pendent | Pendent | | | | Preparar la defensa amb dades verificades |
| Vídeo MP4 | Pendent | Pendent | | | | Revisar l’àudio i la durada |
| ZIP de lliurament | Pendent | Pendent | | | | Validar els quatre fitxers empaquetats |
