# Лабораторная работа №3 — ТПМП

Репозиторий лабораторной №3 («Консольные приложения и SQLite»).

## Ветки

| Ветка | Назначение |
|--------|-------------|
| `main` | Базовая линия: задания 2–3 (SQL для варианта 1 в `lab3-variant1/`), исходники amalgamation SQLite, результаты задания 4 после слияния из `examples` (каталог `examples/` и `EXAMPLES.md`). |
| `examples` | Задание 4: образцы программ на C с подключением к SQLite, размещаются только в каталоге `examples/`, имена файлов вида `exampleN_grGROUP_LastnameFirstname.c`. |
| `dev` | Задание 5: приложение проекта (`project5/`), сборка через `Makefile`, разрабатывается здесь до pull request в `main`. |

## Сборка примера (задание 4)

Из корня репозитория:

```bash
gcc -std=c99 -Wall -I. sqlite3.c examples/example1_gr13_VekoYaroslav.c -o examples/example1_gr13_VekoYaroslav -lm -pthread
gcc -std=c99 -Wall -I. sqlite3.c examples/example2_gr13_VekoYaroslav.c -o examples/example2_gr13_VekoYaroslav -lm -pthread
gcc -std=c99 -Wall -I. sqlite3.c examples/example3_gr13_VekoYaroslav.c -o examples/example3_gr13_VekoYaroslav -lm -pthread
```

## Сборка проекта задания 5

Из каталога `project5`:

```bash
make
```

