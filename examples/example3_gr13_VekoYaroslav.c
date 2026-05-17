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

static void dump_count(sqlite3 *db)
{
	sqlite3_stmt *st = NULL;
	if (sqlite3_prepare_v2(db, "SELECT COUNT(*) FROM t;", -1, &st, NULL) != SQLITE_OK)
		return;
	if (sqlite3_step(st) == SQLITE_ROW)
		printf("%d rows\n", sqlite3_column_int(st, 0));
	sqlite3_finalize(st);
}

int main(void)
{
	sqlite3 *db = NULL;
	if (sqlite3_open(":memory:", &db) != SQLITE_OK)
		return 1;
	if (exec_ok(db, "CREATE TABLE t(x INTEGER NOT NULL);"))
		goto fail;

	if (exec_ok(db, "BEGIN IMMEDIATE TRANSACTION;"))
		goto fail;
	if (exec_ok(db, "INSERT INTO t(x) VALUES(10);"))
		goto fail;
	if (exec_ok(db, "INSERT INTO t(x) VALUES(20);"))
		goto fail;
	if (exec_ok(db, "COMMIT;"))
		goto fail;

	dump_count(db);
	sqlite3_close(db);
	return 0;
fail:
	sqlite3_close(db);
	return 1;
}
