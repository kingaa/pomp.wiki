RSCRIPT = $(R_HOME)/bin/Rscript --vanilla
REXE = $(R_HOME)/bin/R --vanilla --slave

default: FAQ.md pimp-my-pomp.md

%.md: %.Rmd
	PATH=/usr/lib/rstudio/bin/pandoc:$$PATH \
	$(RSCRIPT) -e "rmarkdown::render(\"$*.Rmd\",output_format=\"md_document\")"

clean:
	$(RM) -r cache figure
	$(RM) *.c *.o *.so *.bak
	$(RM) Rplots.pdf
