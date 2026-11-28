LATEXMK := latexmk -pdf -cd -interaction=nonstopmode -halt-on-error -quiet

MASTERS      := src/fr/azgFr.tex src/en/azgEn.tex
CANDIDATURES := $(wildcard candidatures/*/*.tex)

.PHONY: all masters candidatures candidature check clean

all: masters candidatures

masters:
	@for f in $(MASTERS); do $(LATEXMK) "$$f" || exit 1; done

candidatures:
	@for f in $(CANDIDATURES); do $(LATEXMK) "$$f" || exit 1; done

# Usage: make candidature SLUG=<nom-du-fichier-offre-sans-extension>
candidature:
	@test -n "$(SLUG)" || { echo "Usage: make candidature SLUG=<slug>"; exit 1; }
	@test -d "candidatures/$(SLUG)" || { echo "candidatures/$(SLUG) introuvable"; exit 1; }
	@for f in candidatures/$(SLUG)/*.tex; do $(LATEXMK) "$$f" || exit 1; done
	@$(MAKE) --no-print-directory check SLUG=$(SLUG)

# Every generated document must fit on exactly one page.
check:
	@status=0; for pdf in candidatures/$(SLUG)/*.pdf; do \
	  pages=$$(pdfinfo "$$pdf" | awk '/^Pages:/ {print $$2}'); \
	  if [ "$$pages" = "1" ]; then echo "OK   $$pdf (1 page)"; \
	  else echo "FAIL $$pdf ($$pages pages)"; status=1; fi; \
	done; exit $$status

clean:
	@for f in $(MASTERS) $(CANDIDATURES); do latexmk -c -cd -quiet "$$f"; done
