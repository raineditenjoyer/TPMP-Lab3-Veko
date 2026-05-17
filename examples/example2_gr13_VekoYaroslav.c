#include <stdio.h>
#include <sqlite3.h>

static int exec_ok(sqlite3 *db, const char *sql)
{
	char *err = NULL;
	int rc = sqlite3_exec(db, sql, NULL, NULL, &err);
	if (rc != SQLITE_OK) {
		fprintf(stderr, "%s\n", err ? err : sqlite3_errmsg(db));
		sqlite3_free(err);
		return -1;
	}
	return 0;
}

int main(void)
{
	sqlite3 *db = NULL;
	if (sqlite3_open(":memory:", &db) != SQLITE_OK)
		return 1;
	if (exec_ok(db, "CREATE TABLE nums(x INTEGER);") ||
	    exec_ok(db, "INSERT INTO nums(x) VALUES(1),(5),(42);"))
		goto fail;

	sqlite3_stmt *st = NULL;
	const char *sql = "SELECT x FROM nums WHERE x > ? ORDER BY x;";
	if (sqlite3_prepare_v2(db, sql, -1, &st, NULL) != SQLITE_OK)
		goto fail;

	sqlite3_bind_int(st, 1, 2);
	while (sqlite3_step(st) == SQLITE_ROW)
		printf("%d\n", sqlite3_column_int(st, 0));

	sqlite3_finalize(st);
	sqlite3_close(db);
	return 0;
fail:
	sqlite3_close(db);
	return 1;
}
