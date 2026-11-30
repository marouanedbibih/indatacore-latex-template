# InDataCore LaTeX Template

Reusable XeLaTeX template for InDataCore technical documents (SOPs, infrastructure and
architecture documents, deployment guides, backup/restore and DR plans, incident reports,
security audits, PoC and implementation reports, client deliverables).
The look follows the corporate reference document *DAT_SkyID v2.1* (see
[`docs/DESIGN-ANALYSIS.md`](docs/DESIGN-ANALYSIS.md) for the analysis, measurements,
assumptions and known differences).

```
copy the template  →  edit config/metadata.tex  →  write sections/*.tex  →  make pdf
```

A complete example is included: *Kubernetes Persistent Volume Backup and Restoration
Procedure* (12 sections, 23 pages). All its content is fictional.

---

## 1. Project structure

```
indatacore-latex-template/
├── main.tex                 entry point: front matter + list of sections
├── indatacore.cls           document class (do not edit for a new document)
├── Makefile                 pdf / watch / examples / check / clean / zip
├── config/
│   ├── metadata.tex         ★ the only file to edit for a new document
│   ├── brand.tex            company constants (name, tagline, logo file)
│   ├── colors.tex           palette (HEX values measured on the reference)
│   ├── typography.tex       fonts, page geometry, headings, TOC, captions
│   └── packages.tex         every package loaded, in one place
├── components/              one file per component (all loaded by the class)
│   ├── cover.tex  header-footer.tex  front-matter.tex
│   ├── document-control.tex  revision-history.tex
│   ├── tables.tex  figures.tex  code.tex  admonitions.tex  procedures.tex
│   ├── appendix.tex  strings.tex          (strings.tex = FR/EN interface texts)
├── sections/                the content of the example (replace with yours)
├── assets/
│   ├── logos/               indatacore-logo.png
│   ├── images/              your screenshots and figures
│   └── fonts/               bundled free fonts + LICENSES.txt
├── examples/                incident-report-fr.tex, minimal-en.tex
├── docs/DESIGN-ANALYSIS.md  visual-identity analysis of the reference PDF
├── .gitignore
└── README.md
```

## 2. Requirements

| Item | Requirement |
|------|-------------|
| Engine | **XeLaTeX** (default). LuaLaTeX is intended to work but was not tested, see §12 |
| TeX distribution | TeX Live **2023 or later** (Ubuntu 24.04 or later; `tabularray` ≥ 2023 is required) |
| Shell-escape | **not needed** |
| Fonts | bundled (see §10), nothing to install |

### Ubuntu / Debian

```bash
sudo apt update
sudo apt install -y make latexmk \
  texlive-xetex texlive-latex-recommended texlive-latex-extra \
  texlive-fonts-recommended texlive-pictures \
  texlive-lang-french          # French hyphenation patterns (only for language=french)
```

Ubuntu 22.04 ships TeX Live 2021, which is too old for `tabularray`. Use a newer TeX Live
(<https://tug.org/texlive/>, `install-tl`) or Overleaf.

Packages used (all in the Debian packages above): `fontspec`, `polyglossia`, `xcolor`,
`tabularray`, `tcolorbox`, `listings`, `tikz`, `fancyhdr`, `lastpage`, `titlesec`, `tocloft`,
`enumitem`, `caption`, `float`, `adjustbox`, `needspace`, `ragged2e`, `hyperref`, `bookmark`,
`xurl`, `etoolbox`, `iftex`.

## 3. Compile

Always compile **from the project root** (the directory containing `indatacore.cls`):

```bash
make            # = make pdf  → build/main.pdf, copied to ./main.pdf
make check      # build and fail on errors, overfull boxes, undefined references
make watch      # rebuild on every save
make examples   # build examples/*.tex → build/examples/
make clean      # remove auxiliary files (keeps PDFs)
make distclean  # also remove generated PDFs
make zip        # ../indatacore-latex-template.zip without build files
```

Without `make`:

```bash
latexmk -xelatex -interaction=nonstopmode -outdir=build main.tex
```

## 3b. Create a new document

1. Copy the whole folder (or use it as a Git template repository):
   `cp -r indatacore-latex-template my-new-document && cd my-new-document`
2. Edit **`config/metadata.tex`** (title, reference, client, version, …, see §4).
3. Delete the example files in `sections/`, create yours and list them in `main.tex`.
4. `make pdf`.

You never need to touch `indatacore.cls` or the files in `components/` and `config/`
(except `metadata.tex`).

## 4. Metadata (`config/metadata.tex`)

```latex
\idcsetup{
  language = english,            % english | french
  title = {…}, subtitle = {…}, doctype = {Standard Operating Procedure},
  reference = {IDC-SOP-K8S-0042}, project = {K8s PV Backup},
  client = {…}, department = {…},
  author = {…}, reviewer = {…}, approver = {…},
  version = {1.0}, created = {27 November 2026}, updated = {27 November 2026},
  status = {For review},
  confidentiality = confidential,   % public | internal | confidential | restricted
  confnote = {Internal use}, recipients = {…}, contact = {…},
  coverfields = {reference,version,date,status,classification,client,author,contact},
  approval = true, revisions = true, confstatement = true,
  toc = true, lof = true, lot = true, glossary = true, cover = true,
}
\idcAddRevision{date}{version}{author}{sections}{changes}
\idcAddSignature{role}{name}{entity}{date}
```

| Key | Used for |
|-----|----------|
| `title`, `subtitle`, `doctype` | cover; PDF title |
| `reference`, `client`, `confidentiality` | footer ("reference client — level"); cover table |
| `headertitle` | text after "INDATACORE ·" in the header (default: `project` + `v` + `version`) |
| `confidentiality` | header (top right), footer, cover table (red for *confidential*/*restricted*), statement page |
| `coverfields` | rows and order of the cover table; empty fields are skipped. Available: `reference, version, date, status, classification, client, project, department, recipients, author, reviewer, approver, contact` |
| `secondarylogo` | optional second logo on the cover (client/product), e.g. `assets/logos/client.png` |
| `otherlanguage` | second language for mixed documents (`french`/`english`) |
| `codenumbers` | `true` = line numbers in every code block |
| `keywords` | PDF metadata |

Values that contain commas, `=` or `&` must stay inside braces; write `\&` for an ampersand.
Blank lines and `%` comments are allowed inside `\idcsetup{…}`.

## 5. Enable / disable components

Each optional page is a boolean in `\idcsetup`:

| Key (default) | Component |
|---------------|-----------|
| `cover` (true) | cover page with document-control table |
| `approval` (true) | review and approval table (author/reviewer/approver + `\idcAddSignature` rows) |
| `revisions` (true) | revision history |
| `confstatement` (true) | confidentiality statement |
| `toc` (true), `tocself` (false) | table of contents (`tocself`: list "Contents" itself) |
| `lof`, `lot` (false) | list of figures / list of tables |
| `glossary` (true) | glossary section, only if `main.tex` contains `\idcIfEnabled{glossary}{\input{sections/glossary}}` |

Governance tables can also be placed anywhere: `\idcDocumentControl`, `\idcApprovalTable`,
`\idcRevisionTable`, `\idcConfidentialityStatement`.

## 6. Add a section

Create `sections/my-section.tex` and add one line in `main.tex`:

```latex
\input{sections/my-section}
```

Inside the file use `\section{…}`, `\subsection{…}`, `\subsubsection{…}` (numbered),
`\section*{…}` (unnumbered). Headings are kept together with the text that follows.
For appendices: `\idcAppendix[label]{Title}` (listed in the TOC as "Appendix A — Title").

## 7. Insert content

### Code (syntax highlighting, wrapping, optional line numbers)

```latex
\begin{idcbash}[title={backup.sh}, linenos]
velero backup create demo --wait
\end{idcbash}
```

| Environment | Language |
|-------------|----------|
| `idcbash`, `idcyaml`, `idck8s`, `idcansible`, `idcjson`, `idcdocker`, `idcterraform`, `idcjenkins`, `idcsql` | as named (Kubernetes and Ansible use the YAML highlighter, Jenkins uses Groovy) |
| `idcoutput`, `idclog` | command output; logs with ERROR/WARN/OK coloured |
| `idcterminal` | dark terminal; prompts `$ ` and `# ` are highlighted |
| `idccode{<lang>}` | any language known by `listings` |

Options (all optional): `title={…}`, `linenos`, `nolinenos`. Inline: `\code{kubectl get pods}`
(no backslashes inside). From a file: `\idcincludecode{yaml}{path/to/file.yaml}[title={file.yaml}]`.
Highlighting is done by `listings` (no Pygments, no shell-escape); to add keywords or a
language, edit `components/code.tex`.

### Tables

```latex
\idctablecaption{Caption above the table}{tab:label}
\begin{idctable}{colspec={X[2,l] X[1,c] X[3,l]}}
  Header A & Header B & Header C \\
  a        & b        & c \\
\end{idctable}
```

Black header (repeated on every page), beige zebra rows, grid lines, full text width, long
tables break across pages. Use `X[weight,align]` columns (they wrap, so nothing overflows).
Dense table: `\begin{idctable}{colspec={…}, cells={font=\footnotesize}}`.
Ready-made tables: `idcglossary`, `idcreferences`, `idctroubleshooting` (body = rows, see
`sections/`).

### Images, screenshots and diagrams

```latex
\idcfigure{assets/images/topology.png}{Network topology}{fig:topology}
\idcscreenshot{assets/images/grafana.png}{Grafana dashboard}{fig:grafana}   % thin frame
\begin{idcdiagram}{Backup flow}{fig:flow}
  \begin{tikzpicture} … \end{tikzpicture}                  % scaled to the text width
\end{idcdiagram}
```

Images never exceed the text width or 60 % of the page height. Ready-made TikZ styles:
`idc box`, `idc accent`, `idc store`, `idc alert`, `idc ok`, `idc group`, `idc arrow`,
`idc flow`, `idc dashed`, `idc label` (see `sections/architecture.tex`). Prefer PDF/SVG→PDF
for diagrams, PNG for screenshots.

### Steps, checklists, call-outs

```latex
\begin{idcsteps}
  \item \textbf{Do this.} Explanation …
        \begin{idcbash} … \end{idcbash}
  \item …
\end{idcsteps}

\begin{idcchecklist}              % prerequisites / verification
  \item Cluster reachable
  \item[\idcCheckOn] Already done
\end{idcchecklist}

\begin{idcnote}\end{idcnote}   \begin{idctip}\end{idctip}
\begin{idcwarning}[Custom title]\end{idcwarning}   \begin{idccritical}\end{idccritical}
```

Troubleshooting: `idctroubleshooting` (Symptom | Cause | Resolution). References and
hyperlinks: `idcreferences`, `\url{…}`, `\href{…}{…}`, `\ref{…}`.

## 8. French / English

`language = french` (or `english`) switches the interface texts (table headings, TOC titles,
note labels, confidentiality labels, …), hyphenation and typography. Accents and UTF-8 work
natively (XeLaTeX). All texts live in `components/strings.tex`; override one without editing
the class with `\idcsetstring{french}{note}{Remarque}` in `metadata.tex`.
French hyphenation needs `texlive-lang-french`; without it a warning is printed and words are
not hyphenated.

## 9. Maintain the template

* Colours: `config/colors.tex` only. Logo and company strings: `config/brand.tex`.
* Fonts, sizes, geometry, headings, TOC: `config/typography.tex`
  (vertical metrics: top of `indatacore.cls`).
* One component = one file in `components/`. After a change run `make check` and compare with
  the previous PDF.
* Keep the example (`sections/`) compiling: it is the regression test.
* Version the template with Git tags; the metadata of real documents belongs to the document
  repositories, not here.

## 10. Fonts

The reference uses Cambria (text) and Arial (header/footer, TOC), which are proprietary and
are **not** redistributed. The template bundles metric-compatible free fonts in `assets/fonts/`:

| Role | Reference | Bundled substitute | Licence |
|------|-----------|--------------------|---------|
| Text, headings | Cambria | Caladea | Apache 2.0 |
| Header, footer, TOC | Arial | Liberation Sans | SIL OFL 1.1 |
| Code | – | DejaVu Sans Mono | Bitstream Vera/DejaVu (free) |

Licences: `assets/fonts/LICENSES.txt`. If Cambria and Arial are installed on your machine
(and you are licensed to use them) compile with `\documentclass[systemfonts]{indatacore}`
for an exact match; this option is not needed on Overleaf.

## 11. Overleaf

1. Upload the ZIP (*New Project → Upload Project*).
2. *Menu → Compiler*: **XeLaTeX**; *Main document*: `main.tex`; TeX Live 2023 or newer.
3. Compile. No shell-escape is needed. Do not move files out of their folders: paths are
   relative to the project root.

## 12. Known limitations

* LuaLaTeX was not validated (font cache problem in the build sandbox); XeLaTeX is the
  supported engine.
* Overleaf and Ubuntu 22.04 were **not** tested; compiled and validated on TeX Live 2023
  (Debian) with XeLaTeX.
* An unbreakable inline `\code{…}` longer than a line can overflow (break opportunities are
  added after `/ - _ . , = :`).
* `tabularray` cannot read `&`/`\\` generated by macros inside table bodies.
* The logo is a 169×158 px bitmap extracted from the reference PDF; replace it with a vector
  logo for print quality (see `config/brand.tex`).
# indatacore-latex-template
# indatacore-latex-template
# indatacore-latex-template
