.PHONY: watch

.DEFAULT: alto-trombone-exercises.pdf

# both pages, with and without positions, for printing back to back
alto-trombone-exercises.pdf: alto-trombone-exercises.ly _exercises.ly _positions.ly
	lilypond alto-trombone-exercises.ly

watch:
	find . -name '*.ly' | entr make alto-trombone-exercises.pdf
