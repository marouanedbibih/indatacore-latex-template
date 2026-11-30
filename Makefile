# =============================================================================
#  InDataCore LaTeX template -- build file
#
#    make            build main.pdf            (same as `make pdf`)
#    make pdf        build build/main.pdf and copy it to ./main.pdf
#    make watch      rebuild automatically when a file changes
#    make examples   build every file of examples/ into build/examples/
#    make check      build and fail on LaTeX errors, overfull boxes or undefined refs
#    make clean      remove auxiliary files (keeps the PDFs)
#    make distclean  remove auxiliary files and every generated PDF
#    make zip        build, then create ../indatacore-latex-template.zip (includes main.pdf)
#
#  Variables:  MAIN=main   (file to compile, without .tex)
#              ENGINE=xelatex|lualatex
#  No shell-escape is used. Run `make` from the directory containing indatacore.cls.
# =============================================================================

MAIN    ?= main
ENGINE  ?= xelatex
BUILD   ?= build
LATEXMK ?= latexmk

ifeq ($(ENGINE),lualatex)
  ENGINE_FLAG = -lualatex
else
  ENGINE_FLAG = -xelatex
endif

LMK = $(LATEXMK) $(ENGINE_FLAG) -interaction=nonstopmode -halt-on-error \
      -file-line-error -no-shell-escape -outdir=$(BUILD)

SRC = $(wildcard *.tex config/*.tex components/*.tex sections/*.tex) indatacore.cls

.PHONY: all pdf watch examples check clean distclean zip help

all: pdf

pdf: $(BUILD)/$(MAIN).pdf
	@cp $(BUILD)/$(MAIN).pdf $(MAIN).pdf
	@echo "==> $(MAIN).pdf"

$(BUILD)/$(MAIN).pdf: $(SRC) $(wildcard assets/*/*)
	@mkdir -p $(BUILD)
	$(LMK) $(MAIN).tex

watch:
	@mkdir -p $(BUILD)
	$(LMK) -pvc -view=none $(MAIN).tex

examples:
	@mkdir -p $(BUILD)/examples
	@for f in examples/*.tex; do \
	  echo "==> $$f"; \
	  mkdir -p $(BUILD)/examples; \
	  $(LATEXMK) $(ENGINE_FLAG) -interaction=nonstopmode -halt-on-error -file-line-error \
	    -no-shell-escape -outdir=$(BUILD)/examples $$f || exit 1; \
	done
	@echo "PDFs in $(BUILD)/examples/"

check: pdf
	@echo "---- log check ($(BUILD)/$(MAIN).log)"
	@! grep -nE "^! |Overfull|Undefined control|undefined references|LaTeX Warning: Reference" $(BUILD)/$(MAIN).log \
	  && echo "OK: no error, overfull box or undefined reference."

clean:
	-$(LATEXMK) -C -outdir=$(BUILD) $(MAIN).tex >/dev/null 2>&1
	-rm -rf $(BUILD)
	-rm -f *.aux *.log *.out *.toc *.lof *.lot *.fls *.fdb_latexmk *.xdv *.synctex.gz *.bbl *.blg

distclean: clean
	-rm -f $(MAIN).pdf

zip: pdf
	@cd .. && rm -f indatacore-latex-template.zip && \
	  zip -qr indatacore-latex-template.zip indatacore-latex-template \
	  -x '*/build/*' -x '*.aux' -x '*.log' -x '*.xdv' -x '*/.git/*' -x '*.fdb_latexmk'
	@echo "==> ../indatacore-latex-template.zip"

help:
	@sed -n '2,16p' Makefile
