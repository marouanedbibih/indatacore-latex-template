% =============================================================================
%  indatacore.cls -- InDataCore corporate document class
% -----------------------------------------------------------------------------
%  Design is read from config/*.tex (palette, fonts, brand constants) and
%  components/*.tex (cover, header/footer, tables, code, admonitions...).
%  A document only has to:   \documentclass{indatacore}
%                            \input{config/metadata}     % per-document data
%  and, in the body:         \idcFrontMatter  ...content...
%
%  Engine : XeLaTeX or LuaLaTeX, no shell-escape needed.
%  Compile from the PROJECT ROOT so that config/, components/ and assets/ resolve.
% =============================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{indatacore}[2026/11/27 v1.0.0 InDataCore corporate document class]

\RequirePackage{iftex}
\ifXeTeX\else\ifLuaTeX\else
  \ClassError{indatacore}{This class needs XeLaTeX or LuaLaTeX}%
    {Run `make pdf' or `latexmk -xelatex main.tex'.}%
\fi\fi
\RequirePackage{etoolbox}

% ---- Class options ------------------------------------------------------------------
%   english (default) | french   : default language (can also be set in metadata.tex)
%   systemfonts                  : use Cambria/Arial installed on the machine
\newcommand*{\idc@lang}{english}
\newcommand*{\idc@fontmode}{bundled}
\DeclareOption{english}{\renewcommand*{\idc@lang}{english}}
\DeclareOption{french}{\renewcommand*{\idc@lang}{french}}
\DeclareOption{systemfonts}{\renewcommand*{\idc@fontmode}{system}}
\DeclareOption{bundledfonts}{\renewcommand*{\idc@fontmode}{bundled}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[a4paper,11pt]{article}

% ---- Page vertical metrics (tuned against the reference, see docs/DESIGN-ANALYSIS.md)
\newcommand{\idc@geomtop}{67pt}
\newcommand{\idc@geombottom}{83pt}
\newcommand{\idc@headheight}{18pt}
\newcommand{\idc@headsep}{19.8pt}
\newcommand{\idc@footskip}{50.8pt}

% ---- File loader ----------------------------------------------------------------------
\newcommand{\idc@input}[1]{%
  \IfFileExists{#1.tex}{\input{#1.tex}}%
    {\ClassError{indatacore}{Missing file #1.tex}%
      {Compile from the project root (the folder containing indatacore.cls).}}}

\idc@input{config/packages}
\idc@input{config/colors}
\idc@input{config/brand}
\idc@input{components/strings}

% =============================================================================
%  Document settings:  \idcsetup{key=value, ...}
% =============================================================================
\RequirePackage{pgfkeys}

\newif\ifidc@cover          \idc@covertrue
\newif\ifidc@approval       \idc@approvaltrue
\newif\ifidc@revisions      \idc@revisionstrue
\newif\ifidc@toc            \idc@toctrue
\newif\ifidc@tocself        \idc@tocselffalse
\newif\ifidc@lof            \idc@loffalse
\newif\ifidc@lot            \idc@lotfalse
\newif\ifidc@glossary       \idc@glossarytrue
\newif\ifidc@confstatement  \idc@confstatementtrue
\newif\ifidc@codenumbers    \idc@codenumbersfalse

\newcommand{\idc@m@title}{}        \newcommand{\idc@m@subtitle}{}
\newcommand{\idc@m@author}{}       \newcommand{\idc@m@department}{}
\newcommand{\idc@m@client}{}       \newcommand{\idc@m@project}{}
\newcommand{\idc@m@reference}{}    \newcommand{\idc@m@doctype}{}
\newcommand{\idc@m@version}{}      \newcommand{\idc@m@created}{}
\newcommand{\idc@m@updated}{}      \newcommand{\idc@m@reviewer}{}
\newcommand{\idc@m@approver}{}     \newcommand{\idc@m@status}{}
\newcommand{\idc@m@confidentiality}{confidential}
\newcommand{\idc@m@confnote}{}     \newcommand{\idc@m@recipients}{}
\newcommand{\idc@m@contact}{}      \newcommand{\idc@m@headertitle}{}
\newcommand{\idc@m@secondarylogo}{}\newcommand{\idc@m@keywords}{}
\newcommand{\idc@otherlang}{}   % optional second language (english | french) for mixed documents
\newcommand{\idc@m@coverfields}{reference,version,date,status,classification,recipients,author,contact}

\pgfkeys{
  /idc/.is family, /idc/.cd,
  language/.code            = {\renewcommand*{\idc@lang}{#1}},
  otherlanguage/.store in   = \idc@otherlang,
  title/.store in           = \idc@m@title,
  subtitle/.store in        = \idc@m@subtitle,
  author/.store in          = \idc@m@author,
  department/.store in      = \idc@m@department,
  client/.store in          = \idc@m@client,
  project/.store in         = \idc@m@project,
  reference/.store in       = \idc@m@reference,
  doctype/.store in         = \idc@m@doctype,
  version/.store in         = \idc@m@version,
  created/.store in         = \idc@m@created,
  updated/.store in         = \idc@m@updated,
  reviewer/.store in        = \idc@m@reviewer,
  approver/.store in        = \idc@m@approver,
  status/.store in          = \idc@m@status,
  confidentiality/.store in = \idc@m@confidentiality,
  confnote/.store in        = \idc@m@confnote,
  recipients/.store in      = \idc@m@recipients,
  contact/.store in         = \idc@m@contact,
  headertitle/.store in     = \idc@m@headertitle,
  secondarylogo/.store in   = \idc@m@secondarylogo,
  keywords/.store in        = \idc@m@keywords,
  coverfields/.store in     = \idc@m@coverfields,
  cover/.is if              = idc@cover,
  approval/.is if           = idc@approval,
  revisions/.is if          = idc@revisions,
  toc/.is if                = idc@toc,
  tocself/.is if            = idc@tocself,
  lof/.is if                = idc@lof,
  lot/.is if                = idc@lot,
  glossary/.is if           = idc@glossary,
  confstatement/.is if      = idc@confstatement,
  codenumbers/.is if        = idc@codenumbers,
}
% \idcsetup accepts blank lines and comments inside its argument (the \par tokens
% produced by blank lines are removed before pgfkeys parses the list).
\ExplSyntaxOn
\tl_new:N \l__idc_setup_tl
\NewDocumentCommand{\idcsetup}{ +m }
  {
    \tl_set:Nn \l__idc_setup_tl {#1}
    \tl_remove_all:Nn \l__idc_setup_tl { \par }
    \tl_put_left:Nn \l__idc_setup_tl { /idc/.cd, }
    \exp_args:NV \pgfkeys \l__idc_setup_tl
  }
\ExplSyntaxOff

% Access to a field from the document body, e.g. \idcMeta{title}
\newcommand{\idcMeta}[1]{\csname idc@m@#1\endcsname}

% ---- Language (polyglossia must be configured in the preamble) --------------------------
\AtEndPreamble{%
  \setmainlanguage{\idc@lang}%
  \ifdefempty{\idc@otherlang}{}{\setotherlanguage{\idc@otherlang}}%
}

% ---- Derived values -----------------------------------------------------------------------
%  Confidentiality label (translated), upper-case variant and "alert" flag.
\newcommand{\idcConfLabel}{%
  \ifcsname idc@str@\idc@lang @conf@\idc@m@confidentiality\endcsname
    \idcT{conf@\idc@m@confidentiality}%
  \else \idc@m@confidentiality \fi}
\newcommand{\idcConfLabelCaps}{{\protected@edef\idc@tmp{\idcConfLabel}\expandafter\MakeUppercase\expandafter{\idc@tmp}}}
\newcommand{\idc@conftext}{%
  \idcConfLabel\ifdefempty{\idc@m@confnote}{}{\ \textemdash\ \idc@m@confnote}}
\newcommand{\idcClassificationText}{%
  \ifdefstring{\idc@m@confidentiality}{confidential}
    {\textcolor{idcRed}{\bfseries\idc@conftext}}
    {\ifdefstring{\idc@m@confidentiality}{restricted}
      {\textcolor{idcRed}{\bfseries\idc@conftext}}
      {\idc@conftext}}}
\newcommand{\idcDocDate}{%
  \ifdefempty{\idc@m@updated}
    {\ifdefempty{\idc@m@created}{\today}{\idc@m@created}}
    {\idc@m@updated}}
\newcommand{\idcHeaderTitle}{%
  \ifdefempty{\idc@m@headertitle}
    {\idc@m@project\ifdefempty{\idc@m@version}{}{\ifdefempty{\idc@m@project}{}{\space}v\idc@m@version}}
    {\idc@m@headertitle}}

% =============================================================================
%  Load design
% =============================================================================
\idc@input{config/typography}
\idc@input{components/header-footer}
\idc@input{components/tables}
\idc@input{components/figures}
\idc@input{components/code}
\idc@input{components/admonitions}
\idc@input{components/procedures}
\idc@input{components/document-control}
\idc@input{components/revision-history}
\idc@input{components/cover}
\idc@input{components/front-matter}
\idc@input{components/appendix}

% ---- Hyperlinks and PDF metadata ------------------------------------------------------------
\hypersetup{
  colorlinks=true, linkcolor=black, citecolor=idcLink, urlcolor=idcLink, filecolor=idcLink,
  bookmarksnumbered=true, pdfborder={0 0 0}, unicode=true, pdfcreator={XeLaTeX / indatacore.cls}}
\AtBeginDocument{%
  \hypersetup{
    pdftitle={\idc@m@title\ifdefempty{\idc@m@subtitle}{}{ -- \idc@m@subtitle}},
    pdfauthor={\idc@m@author},
    pdfsubject={\idc@m@doctype\ifdefempty{\idc@m@reference}{}{ -- \idc@m@reference}},
    pdfkeywords={\idc@m@keywords}}}
\endinput
