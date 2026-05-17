PROJECT_ROOT=..

CC=gcc
CFLAGS=-std=c99 -Wall -Wextra -I$(PROJECT_ROOT) -Isrc
LDFLAGS=-lm -pthread

all: app

sqlite3_repo.o: $(PROJECT_ROOT)/sqlite3.c
	$(CC) $(CFLAGS) -c $(PROJECT_ROOT)/sqlite3.c -o $@

src/main.o: src/main.c
	$(CC) $(CFLAGS) -c $< -o $@

app: sqlite3_repo.o src/main.o
	$(CC) sqlite3_repo.o src/main.o -o app $(LDFLAGS)

.PHONY: all clean

clean:
	rm -f sqlite3_repo.o src/main.o app app.exe
