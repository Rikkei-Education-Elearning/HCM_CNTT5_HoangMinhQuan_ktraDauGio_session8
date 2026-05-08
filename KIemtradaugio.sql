CREATE DATABASE BookStoreDB;

USE BookStoreDB;

CREATE TABLE Category (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE Book (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    status INT DEFAULT 1,
    publish_date DATE,
    price DECIMAL(15,0),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

CREATE TABLE BookOrder (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    book_id INT,
    order_date DATE DEFAULT (CURRENT_DATE),
    delivery_date DATE,
    FOREIGN KEY (book_id) REFERENCES Book(book_id) ON DELETE CASCADE
);

ALTER TABLE Book
ADD author_name VARCHAR(100);

ALTER TABLE BookOrder 
CHANGE customer_name customer_name VARCHAR(200);

ALTER TABLE bookorder 
ADD CONSTRAINT ck_delivery_date CHECK (delivery_date >= order_date);

INSERT INTO category (category_name, description)
VALUES
    ('IT & Tech', 'Sách lập trình'),
    ('Buisness', 'Sách kinh doanh'),
    ('Novel', 'Tiểu thuyết');

INSERT INTO  book (title, status, publish_date, price, category_id, author_name)
VALUES
    ('Clean code', 1, '2025-05-10', 50000, 1, 'Robert C. Martin'),
    ('Đắc Nhân Tâm', 0, '2018-08-20', 150000, 2, 'Dale Carniege'),
    ('Javascript Nâng Cao', 1, '2023-01-15', 350000, 1, 'Kyle Simpson'),
    ('Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');


INSERT INTO bookorder (order_id, customer_name, book_id, order_date, delivery_date)
VALUES
    (101, 'Nguyen Hai Pham', 1, '2025-01-10', '2025-01-15'),
    (102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
    (103, 'Le Hoang Yen', 4, '2025-03-12', NULL);

UPDATE book
SET price = price + 50000
WHERE category_id = 1;

UPDATE bookorder
SET delivery_date = '2025-12-31'
WHERE delivery_date IS NULL;

SELECT title, author_name,
    CASE (status)
        WHEN 1 THEN 'Còn hàng'
        WHEN 0 THEN 'Hết hàng'
    END AS status
    FROM book;

SELECT UPPER(title) Title, (YEAR(CURRENT_DATE) - YEAR(publish_date)) diff_year
FROM book; 

SELECT b.title, b.price, c.category_name
FROM book b
JOIN category c
ON b.category_id = c.category_id;

SELECT *
FROM book
ORDER BY price DESC
LIMIT 2;

SELECT category_id, COUNT(*) AS total_books
FROM book
GROUP BY category_id
HAVING COUNT(*) > 2;

SELECT *
FROM book
WHERE price > (SELECT AVG(price) FROM book);