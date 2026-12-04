DROP TABLE IF EXISTS books;

CREATE TABLE books (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    author VARCHAR(50),
    year INT,
    category VARCHAR(30)
);

INSERT INTO
    books (title, author, year, category)
VALUES (
        'O''tkan kunlar',
        'Abdulla Qodiriy',
        1925,
        'Roman'
    ),
    (
        'Mehrobdan chayon',
        'Abdulla Qodiriy',
        1929,
        'Roman'
    ),
    (
        'Sariq devni minib',
        'Xudoyberdi To''xtaboyev',
        1964,
        'Sarguzasht'
    ),
    (
        'Shum bola',
        'G''afur G''ulom',
        1936,
        'Qissa'
    ),
    (
        'Ikki eshik orasi',
        'O''tkir Hoshimov',
        1986,
        'Roman'
    ),
    (
        'Dunyoning ishlari',
        'O''tkir Hoshimov',
        1982,
        'Qissa'
    );

UPDATE books SET year = 1926 WHERE title = 'O''tkan kunlar';

DELETE FROM books WHERE title = 'Shum bola';

SELECT category, COUNT(*) AS kitoblar_soni
FROM books
GROUP BY
    category;