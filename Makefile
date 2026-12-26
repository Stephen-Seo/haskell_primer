all: main

main: Fibonacci.hs main.hs
	ghc --make main.hs

.PHONY: clean

clean:
	rm -f Fibonacci.hi
	rm -f Fibonacci.o
	rm -f main
	rm -f main.hi
	rm -f main.o
