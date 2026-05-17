#include <stdio.h>
#include <stdlib.h>

#include <sqlite3.h>

#define DB_PATH "lab3.sqlite"

static int open_db(sqlite3 **db)
{
	return sqlite3_open(DB_PATH, db);
}

static void print_menu(void)
{
	printf("0 - выход\n");
	printf("1 - версия SQLite\n");
}

int main(void)
{
	sqlite3 *db = NULL;
	int rc;
	int opened = 0;

	for (;;) {
		print_menu();
		char line[64];
		if (!fgets(line, sizeof line, stdin))
			break;
		int cmd = atoi(line);
		switch (cmd) {
		case 0:
			if (opened)
				sqlite3_close(db);
			return 0;
		case 1:
			if (!opened) {
				rc = open_db(&db);
				if (rc != SQLITE_OK) {
					fprintf(stderr, "%s\n", sqlite3_errmsg(db));
					sqlite3_close(db);
					return 1;
				}
				opened = 1;
			}
			printf("%s\n", sqlite3_libversion());
			break;
		default:
			printf("Неизвестная команда\n");
		}
	}
	if (opened)
		sqlite3_close(db);
	return 0;
}
