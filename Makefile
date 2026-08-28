CC=gcc
CFLAGS=-Wall -Wextra -Isrc
COVFLAGS=--coverage

all: main

main: src/main.c src/greet.c
	$(CC) $(CFLAGS) -o main src/main.c src/greet.c

test: tests/test_greet.c src/greet.c
	$(CC) $(CFLAGS) $(COVFLAGS) -o test_greet tests/test_greet.c src/greet.c
	./test_greet
	gcovr --sonarqube -r . -o coverage.xml

clean:
	rm -f main test_greet *.gcda *.gcno coverage.xml
