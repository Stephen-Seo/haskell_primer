SOURCES := \
	Fibonacci.hs \
	main.hs

all: main

main: ${SOURCES}
	ghc --make main.hs -fforce-recomp

.PHONY: clean

clean:
	rm -f Fibonacci.hi
	rm -f Fibonacci.o
	rm -f main
	rm -f main.hi
	rm -f main.o
