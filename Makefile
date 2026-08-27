CC=gcc
CFLAGS=-Wall -Wextra -Isrc

all: main

main: src/main.c src/greet.c
	$(CC) $(CFLAGS) -o main src/main.c src/greet.c

test: tests/test_greet.c src/greet.c
	$(CC) $(CFLAGS) -o test_greet tests/test_greet.c src/greet.c
	./test_greet

clean:
	rm -f main test_greet
