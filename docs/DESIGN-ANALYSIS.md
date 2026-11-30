# Visual identity analysis — `DAT_SkyID_v2.1.pdf`

Method: the reference PDF (13 pages, A4, *Skia/PDF – Google Docs renderer*, original file
`DAT_SkyID_v2.0.docx`) was analysed with `pdfinfo`, `pdffonts`, `pdfplumber` (vector rules,
fills, character fonts/sizes/colours, image boxes) and page renders. Every colour and
distance below is **measured**, not taken from a brand guide. Where the reference is
ambiguous or inconsistent, the choice made by the template is listed in §9.
The confidential content of the reference (text, architecture diagrams, the Sky-ID product
logo) was **not** copied into the template or the example.

## 1. Logo

| Item | Observation |
|------|-------------|
| Company logo | brain-shaped multicolour mark + wordmark "IN**DATA** CORE" + tagline "AI & Digital Solutions" |
| Embedded as | **bitmap** 169 × 158 px, placed at x = 62…153 pt, y = 145…230 pt on the cover (≈ 91 × 86 pt) |
| Wordmark colours (sampled) | yellow `#F3BE37`, red `#EC4C31`, tagline grey `#504848` |
| Extraction | lossless extraction of the embedded image → `assets/logos/indatacore-logo.png` (the owner's own logo, from the owner's document). A vector master should replace it for print |
| Product logo (Sky-ID, right of the cover) | **not** extracted/redistributed; the class offers `secondarylogo` for a client/product logo |
| Usage | cover only; the running header/footer use the text "INDATACORE" in bold |

## 2. Colours

| Name (template) | HEX | RGB | Use in the reference |
|-----------------|-----|-----|----------------------|
| `idcBlack` | `#000000` | 0, 0, 0 | table header fill, H1/H2 text, H1 underline (2 pt) |
| `idcYellow` | `#FFC000` | 255, 192, 0 | header rule (y = 48 pt), bar at the left of H3 |
| `idcRed` | `#C00000` | 192, 0, 0 | footer rule (y = 795 pt), cover rule (y = 264.5 pt), "Confidentiel" value on the cover |
| `idcBeige` | `#F5F0E6` | 245, 240, 230 | zebra rows (rows 2, 4, … of the body; first body row white) |
| `idcBorder` | `#BFBFBF` | 191, 191, 191 | table grid (0.75 pt) |
| `idcText` | `#2C2C2C` | 44, 44, 44 | body text, table text |
| `idcInk` | `#1A1A1A` | 26, 26, 26 | page numbers, secondary body text |
| `idcGrey` | `#595959` | 89, 89, 89 | header/footer text, subtitle, captions |
| `idcGreen` | `#2E6B57` | 46, 107, 87 | H3 headings, callout titles |
| white | `#FFFFFF` | | header row text |

Colours **not** in the reference (derived by the template for components that the
reference does not have): admonition bars/backgrounds (note/tip/warning/critical, derived
from the palette), code background `#FAF8F3`, code syntax colours, dark terminal
`#1A1A1A`. They are isolated in `config/colors.tex`.

## 3. Fonts and type hierarchy

| Element | Reference font | Size | Colour | Template |
|---------|----------------|------|--------|----------|
| Body | Cambria | 11 pt (line pitch ≈ 16 pt) | `#2C2C2C` | Caladea 11/16 |
| Heading 1 | Cambria Bold, **small caps** | 18 pt initial, 12.6 pt (70 %) for the rest | black | scaled capitals, same sizes; 2 pt black rule below |
| Heading 2 | Cambria Bold | 14 pt | black | idem |
| Heading 3 | Cambria Bold | 12 pt | `#2E6B57` | idem + 3 pt yellow bar at the left |
| Heading 4 | – (absent) | – | – | extension: 11 pt bold run-in |
| Table text | Cambria | 10 pt (9 pt in dense tables) | `#2C2C2C` | `\small` (10 pt) |
| Table header | Cambria Bold | 10 pt | white on black | idem, centred |
| Subtitle (cover) | Cambria Italic | 14 pt | `#595959` | idem |
| Document type (cover) | Cambria Bold, upper case | 14 pt | `#2C2C2C` | idem |
| Cover title | Cambria Bold | 22 pt | black | idem |
| Running header | Arial (bold company, grey title) | 9 pt; "CONFIDENTIEL" Arial Bold 8 pt | black / `#595959` | Liberation Sans |
| Footer | Arial | 8 pt, `#595959` (company in bold black), page "n / N" with bold n | | idem |
| TOC | Arial | 11 pt, black, rule leaders, pitch ≈ 15.7 pt, indents 0 / 22 / 52 pt (template; the numbers need room) | | idem |
| Code | – (no code in the reference) | – | – | DejaVu Sans Mono 9.4 pt × 0.86 |

Cambria and Arial are proprietary and not redistributed; the metric-compatible free fonts
Caladea and Liberation Sans are bundled (see README §10) and the `systemfonts` class option
uses the real fonts when installed. One occurrence of Times New Roman appears in the
reference (isolated glyphs) and is treated as an artefact.

## 4. Page geometry

* A4 (596 × 842 pt in the PDF), left/right margins **55 pt** (rules and tables span x = 55…540).
* Header text top y = 33.2 pt, yellow rule y = 48 pt, first body line top y = 68.1 pt.
* Footer rule y = 795 pt, footer text top y = 803.6 pt.
* Paragraph spacing ≈ 5 pt; no first-line indent; left-aligned (ragged right).
* Template values (measured on the compiled example, page 2): header text 33.2, rule 48.0,
  body 68.1, footer rule 795.0, footer text 803.5 → **≤ 0.1 pt** from the reference.

## 5. Cover page

Distances from the top of the page (reference → template, measured on the compiled PDF):

| Element | Reference | Template |
|---------|-----------|----------|
| Logos row | 145…230 pt | 145…230 pt |
| Red rule (2.25 pt) | 264.5 | 265.1 |
| Document type (caps, centred) | 328.1 | 328.7 |
| Title (22 pt bold, centred) | 355.9 | 356.6 |
| Subtitle (italic) | 390.3 | +34 pt below the title baseline |
| Document-control table | starts 464.3 (1-line title) | starts 464 + 27 pt per extra title line |
| Table row pitch | 21.0…21.8 pt | 21.5 pt |

Document-control table: two columns (*Champ / Valeur*), black header row, beige zebra, rows:
reference, version, date, status, classification (value in **bold red** when confidential),
recipients, main author, contact.

## 6. Other front-matter pages

1. **Signatures** (heading + one intro sentence + table *Rôle · Nom & Prénom · Entité · Date ·
   Signature*; placeholder rows in the reference such as "<À RENSEIGNER>").
2. **Historique des évolutions** (*Date · Version · Auteur · Chapitres · Modifications*).
3. **Sommaire** (TOC in Arial, right-aligned page numbers on rule leaders), then glossary,
   reference documents.
4. In the reference the approval and revision tables share page 2; the template puts them on
   separate pages by default (cleaner when rows are added). The confidentiality statement
   page is an addition (the reference carries the classification only in the header, footer
   and cover table).

## 7. Header, footer, page numbers

* Header: left "**INDATACORE** · *document short name + version*", right "CONFIDENTIEL"
  (bold), yellow 2 pt rule below.
* Footer: red 2 pt rule above; left "**INDATACORE** · AI & Digital Solutions", centre
  "reference client — level", right "**n** / N" (current / total pages).
* Same header/footer on every page including the cover.

## 8. Tables, figures, other elements

* Tables: black header (white bold text), 0.75 pt `#BFBFBF` grid, zebra `#F5F0E6`, cell
  padding ≈ 6 pt horizontally; widths vary between tables in the reference.
* Figures: centred images, caption under the figure ("Figure n — …", italic grey, centred).
  The captions of tables are placed above (template choice).
* No footnotes, no page background, no watermark in the reference.
* Metadata: PDF title is the source file name (`DAT_SkyID_v2.0.docx`, i.e. not curated);
  the template fills Title/Author/Subject/Keywords from the metadata file.
* Confidentiality: stated in header, footer, cover table; there is no separate statement.

## 9. Assumptions, differences and limits

| # | Topic | Decision / limit |
|---|-------|------------------|
| 1 | Fonts | Free metric-compatible substitutes; letter shapes differ slightly from Cambria/Arial |
| 2 | Logo | Low-resolution bitmap kept as is (no redrawing, no invented vector) |
| 3 | Small caps | Reference synthesises them (scaled capitals); the template does the same, independent of the font |
| 4 | Table widths | The reference tables have inconsistent widths; the template uses the full text width |
| 5 | H1 spacing | The reference spacing before H1 varies; the template uses one constant value |
| 6 | Rule colours | Header/footer rules use the Office colours measured in the PDF (`#FFC000`, `#C00000`), which differ slightly from the logo colours (`#F3BE37`, `#EC4C31`) |
| 7 | Header/footer content | Left/centre/right composition (title, reference, client, level) is inferred from one document; other layouts were not observed |
| 8 | Components absent in the reference | Admonitions, code blocks, steps, checklists, list of figures/tables, appendix headings, glossary layout: designed with the corporate palette, not copied |
| 9 | Language | Reference is French; the template supports French and English (interface strings translated by the template author, review recommended) |
| 10 | Section numbering | Reference numbers "1.", "2.1.", "7.3.1."; the template numbers H1–H3 and prints a trailing dot in the body, none in the TOC |
| 11 | Validation | Compared numerically (positions) and visually (page renders) with the reference; a pixel-exact match is not possible with different fonts |
