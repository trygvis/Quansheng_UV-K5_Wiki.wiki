# This Makefile is used to build a PDF of the custom manual pages, including
# their appendixes. The actual PDF is made by a Github action in the main
# Quanshang_UV-K5_Wiki repository, not this Wiki repository.
# To build the PDF locally, make sure you either have a recent release of pandoc
# and typst installed. If you don't set these two before running make:
#
# export PANDOC=$(echo docker run --rm -v $(pwd):$(pwd) -u $(id -u):$(id -g) -w $(pwd) pandoc/core:3.7)
# export TYPST=$(echo docker run --rm -v $(pwd):$(pwd) -u $(id -u):$(id -g) -w $(pwd) ghcr.io/typst/typst:0.14.0)

LUA_FILTER=pdf-filter.lua
PANDOC ?= pandoc
TYPST  ?= typst

all: Manual_EN.pdf
all: Manual_DE.pdf

Manual_EN.typ: Manual_EN_PDF.md
Manual_DE.typ: Manual_DE_PDF.md

Manual_EN.pdf:
Manual_DE.pdf:

clean:
	rm -vf *.pdf *.typ

%.typ: %.md $(sort $(wildcard Manual_Appendix_*.md)) $(LUA_FILTER)
	$(PANDOC) \
		--standalone \
		--extract-media=media \
		--lua-filter=$(LUA_FILTER) \
		--read=gfm \
		--write=typst \
		-o $@ $(filter Manual_%_PDF.md,$^) $(filter-out Manual_%_PDF.md,$(filter %.md,$^))

%.pdf: %.typ
	$(TYPST) compile $< $@

.PRECIOUS: %.pdf %.typ

ifneq ($(V),1)
.SILENT:
endif

# vim: ft=make noet ts=8 sw=8:
