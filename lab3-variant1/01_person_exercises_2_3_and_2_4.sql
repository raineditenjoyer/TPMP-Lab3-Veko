PRAGMA foreign_keys = OFF;

BEGIN;

DROP TABLE IF EXISTS person;
DROP TABLE IF EXISTS category;

CREATE TABLE person (
    id               INTEGER PRIMARY KEY AUTOINCREMENT,
    surname          TEXT    NOT NULL,
    name_part        TEXT    NOT NULL,
    patronymic       TEXT,
    gender           TEXT    NOT NULL,
    nationality      TEXT    NOT NULL,
    height_cm        INTEGER NOT NULL CHECK (height_cm > 0 AND height_cm < 300),
    weight_kg        REAL    NOT NULL CHECK (weight_kg > 0),
    birth_year       INTEGER NOT NULL CHECK (birth_year BETWEEN 1900 AND 2100),
    birth_month      INTEGER NOT NULL CHECK (birth_month BETWEEN 1 AND 12),
    birth_day        INTEGER NOT NULL CHECK (birth_day BETWEEN 1 AND 31),
    phone            TEXT    NOT NULL,
    postal_code      TEXT    NOT NULL,
    country          TEXT    NOT NULL,
    oblast           TEXT    NOT NULL,
    district         TEXT    NOT NULL,
    city             TEXT    NOT NULL,
    street           TEXT    NOT NULL,
    house            TEXT    NOT NULL,
    apartment        TEXT
);

INSERT INTO person (
    surname, name_part, patronymic, gender, nationality,
    height_cm, weight_kg, birth_year, birth_month, birth_day,
    phone, postal_code, country, oblast, district, city, street, house, apartment
) VALUES
('Иванов',    'Иван',     'Иванович',       'муж', 'беларус',       172, 80.5, 1999, 3,  15, '+375291111111', '220000', 'Беларусь', 'Минская',       'Центральный', 'Минск',    'пр. Независимости', '10',  '101'),
('Петрова',   'Мария',    'Сергеевна',      'жен', 'беларус',       159, 55.0, 2005, 7,   8, '+375292222222', '220001', 'Беларусь', 'Гомельская',    'Жлобинский',  'Жлобин',   'ул. Ленина',        '25',   NULL),
('Сидоров',   'Пётр',     'Олегович',       'муж', 'русский',       181, 90.2, 1994, 11,  2, '+375293333333', '220002', 'Беларусь', 'Брестская',     'Барановичский','Барановичи','ул. Советская',    '7',    '12'),
('Козлова',   'Елена',    'Андреевна',      'жен', 'русская',       165, 70.5, 2000, 1,   31, '+375294444444', '220003', 'Беларусь', 'Витебская',    'Оршанский',   'Орша',      'пр. Строителей',    '101', NULL),
('Павлов',    'Дмитрий',  'Юрьевич',        'муж', 'беларус',       168, 75.9, 2002, 6,  20, '+375295555555', '220004', 'Беларусь', 'Могилёвская',  'Могилевский', 'Могилёв',   'ул. Первомайская', '3',    '56'),
('Павлова',   'Яна',      'Фёдоровна',      'жен', 'украинка',      162, 58.7, 2003, 4,   9, '+375296666666', '220005', 'Беларусь', 'Гродненская',  'Лидский',     'Лида',      'ул. Горбачева',    '14',   '7'),
('Павлин',    'Ярослав',  'Евгеньевич',     'муж', 'поляк',         174, 68.8, 2001, 9,   18, '+375297777777', '220006', 'Беларусь', 'Гомельская',   'Гомельский',  'Гомель',    'ул. Советская',    '220', NULL),
('Петровски', 'Александр','Николаевич',     'муж', 'немец',         190, 88.8, 1990, 2,   29, '+375298888888', '220007', 'Беларусь', 'Минская',      'Солигорский', 'Солигорск','ул. Каспия',       '4',    '2');

COMMIT;

SELECT * FROM person;

SELECT * FROM person ORDER BY id;
SELECT * FROM person ORDER BY surname COLLATE NOCASE, name_part COLLATE NOCASE;

SELECT * FROM person ORDER BY id DESC LIMIT 5;

SELECT * FROM person WHERE id = 5;

SELECT * FROM person WHERE surname LIKE 'П%' COLLATE NOCASE;

ALTER TABLE person RENAME TO person_archive;
ALTER TABLE person_archive RENAME TO person;

UPDATE person SET phone = '+375290000000' WHERE id = 2;
SELECT id, surname, phone FROM person WHERE id = 2;

INSERT INTO person (
    surname, name_part, patronymic, gender, nationality,
    height_cm, weight_kg, birth_year, birth_month, birth_day,
    phone, postal_code, country, oblast, district, city, street, house, apartment
) VALUES ('DelDemoId', '-', '-', '-', '-', 160, 50, 2000, 1, 1,
          '-', '000001', '-', '-', '-', '-', '-', '-', '-');

DELETE FROM person WHERE id = last_insert_rowid();

INSERT INTO person (
    surname, name_part, patronymic, gender, nationality,
    height_cm, weight_kg, birth_year, birth_month, birth_day,
    phone, postal_code, country, oblast, district, city, street, house, apartment
) VALUES ('DelDemoSurname', '-', '-', '-', '-', 160, 50, 2000, 1, 2,
          '-', '000002', '-', '-', '-', '-', '-', '-', '-');

DELETE FROM person WHERE surname = 'DelDemoSurname';

SELECT *,
       printf('%04d-%02d-%02d', birth_year, birth_month, birth_day) AS birth_iso
FROM person
ORDER BY birth_year DESC, birth_month DESC, birth_day DESC
LIMIT 1;

CREATE TABLE category (
    id INTEGER PRIMARY KEY,
    position_name TEXT NOT NULL,
    position_description TEXT NOT NULL
);

ALTER TABLE person ADD COLUMN email TEXT DEFAULT '';
ALTER TABLE person ADD COLUMN position_id INTEGER REFERENCES category(id);

INSERT INTO category (id, position_name, position_description) VALUES
(1, 'Инженер', 'Разработка и сопровождение ПО'),
(2, 'Учитель', 'Преподавание учебной дисциплины'),
(3, 'Бухгалтер', 'Финансовый учёт организации'),
(4, 'Врач', 'Оказание медицинских услуг'),
(5, 'Художник', 'Разработка визуального стиля');

UPDATE person SET position_id = 1 WHERE id = 1;
UPDATE person SET position_id = 2 WHERE id IN (2, 5);
UPDATE person SET position_id = 3 WHERE id = 7;
UPDATE person SET position_id = 4 WHERE id IN (4, 6);
UPDATE person SET position_id = 5 WHERE id IN (3, 8);

SELECT p.id AS person_id,
       p.surname,
       p.name_part,
       printf('%02d.%02d.%04d', p.birth_day, p.birth_month, p.birth_year) AS dob,
       c.position_name
FROM person p
LEFT JOIN category c ON p.position_id = c.id;

SELECT COUNT(*) AS taller_than_164
FROM person WHERE height_cm > 164;

SELECT SUM(weight_kg) AS weight_sum_below_76
FROM person WHERE weight_kg < 76;

SELECT MIN(height_cm) AS min_height, MAX(height_cm) AS max_height FROM person;

SELECT p.*, c.position_name, c.position_description
FROM person p
INNER JOIN category c ON p.position_id = c.id AND c.id = 4;
