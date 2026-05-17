PRAGMA foreign_keys = OFF;

DROP TABLE IF EXISTS Spendings;
DROP TABLE IF EXISTS Goods;
DROP TABLE IF EXISTS Shops;
DROP TABLE IF EXISTS Categories;

CREATE TABLE Categories (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    notes TEXT DEFAULT ''
);

CREATE TABLE Shops (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    shop_name TEXT NOT NULL
);

CREATE TABLE Goods (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    tracked_name TEXT NOT NULL,
    detail TEXT DEFAULT ''
);

CREATE TABLE Spendings (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    goods_id INTEGER NOT NULL REFERENCES Goods(id),
    shop_id INTEGER NOT NULL REFERENCES Shops(id),
    rub REAL NOT NULL,
    spent_on TEXT DEFAULT (date('now'))
);

INSERT INTO Categories (name, notes) VALUES
('Питание', 'Продукты и общепит'),
('Транспорт', 'Билеты, такси');

INSERT INTO Shops (shop_name) VALUES ('ЕвропаОпт'), ('МаркетСтрит'), ('ПерекрестОк');

INSERT INTO Goods (tracked_name, detail) VALUES
('Йогурты', ''),
('Наушники', ''),
('Стул офисный', ''),
('Комплект кабелей', '');

INSERT INTO Spendings (goods_id, shop_id, rub, spent_on) VALUES
(1, 1, 150.75, '2026-03-04'),
(1, 3, 95.90, '2026-03-06'),
(2, 2, 350.40, '2026-03-10'),
(3, 1, 459.99, '2026-04-02'),
(3, 3, 120.80, '2026-05-07'),
(4, 3, 45.55, '2026-03-07'),
(4, 2, 210.05, '2026-06-07');

SELECT *
FROM Categories;

SELECT g.tracked_name AS product_name,
       s.shop_name,
       sp.rub AS amount_rub
FROM Spendings AS sp
INNER JOIN Goods AS g ON g.id = sp.goods_id
INNER JOIN Shops AS s ON s.id = sp.shop_id
WHERE sp.rub > 200
ORDER BY
    g.tracked_name COLLATE NOCASE ASC,
    s.shop_name COLLATE NOCASE ASC,
    amount_rub DESC;
