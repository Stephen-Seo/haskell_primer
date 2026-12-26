SOURCES := \
	Fibonacci.hs \
	main.hs

OBJECTS := $(patsubst %.hs,%.o,${SOURCES})

all: main

main: ${OBJECTS}
	ghc -o main $^

%.o: %.hs
	ghc -c -O -o $@ $<

.PHONY: clean

clean:
	rm -f Fibonacci.hi
	rm -f Fibonacci.o
	rm -f main
	rm -f main.hi
	rm -f main.o
