-- ============================================================
--  ShopEasy  -  E-Commerce Database
--  Database name: ecommerce_db
-- ------------------------------------------------------------
--  This file matches the REAL structure of ecommerce_db exactly:
--      admin, users, categories, products, orders, order_details
--
--  *** IMPORTANT - READ BEFORE IMPORTING ***
--  This file is for creating the database FROM SCRATCH on a new
--  computer. The DROP TABLE lines below DELETE ALL EXISTING DATA
--  (your customers, orders and products).
--
--  If you already have a working ecommerce_db and only want to
--  repair it, DO NOT import this file. Import database-fix.sql
--  instead - it updates the database without deleting anything.
--
--  HOW TO IMPORT (fresh install only):
--    1. Open http://localhost/phpmyadmin
--    2. Click the "Import" tab at the top.
--    3. Click "Choose File" and pick this file (database.sql).
--    4. Scroll down and click "Go".
-- ============================================================

CREATE DATABASE IF NOT EXISTS ecommerce_db
    DEFAULT CHARACTER SET utf8mb4
    COLLATE utf8mb4_general_ci;
USE ecommerce_db;

-- Remove old tables so this file can be imported again cleanly.
-- (Order matters because of foreign keys: children first, parents last.)
DROP TABLE IF EXISTS order_details;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS admin;
DROP TABLE IF EXISTS users;

-- ------------------------------------------------------------
--  Table: admin
--  Staff accounts that can log in to the admin panel.
--  NOTE: the table is called "admin" (singular).
-- ------------------------------------------------------------
CREATE TABLE admin (
    id       INT(11) AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50)  NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

-- ------------------------------------------------------------
--  Table: users
--  Customers who register on the website.
--  The password column stores a hash, never plain text.
-- ------------------------------------------------------------
CREATE TABLE users (
    id         INT(11) AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    email      VARCHAR(100) NOT NULL UNIQUE,
    password   VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
--  Table: categories
--  Product categories (Electronics, Clothing, ...).
-- ------------------------------------------------------------
CREATE TABLE categories (
    id   INT(11) AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- ------------------------------------------------------------
--  Table: products
--  category_id is a FOREIGN KEY pointing to categories.id.
--  If a category is deleted its products are kept, but their
--  category_id becomes NULL (shown as "Uncategorized").
-- ------------------------------------------------------------
CREATE TABLE products (
    id          INT(11) AUTO_INCREMENT PRIMARY KEY,
    category_id INT(11) NULL,
    name        VARCHAR(150) NOT NULL,
    description TEXT NULL,
    stock       INT(11) NOT NULL DEFAULT 0,
    price       DECIMAL(10,2) NOT NULL,
    image       VARCHAR(255) NULL,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
);

-- ------------------------------------------------------------
--  Table: orders
--  One row per placed order, linked to the user who ordered.
-- ------------------------------------------------------------
CREATE TABLE orders (
    id           INT(11) AUTO_INCREMENT PRIMARY KEY,
    user_id      INT(11) NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    phone        VARCHAR(20) NULL,
    address      TEXT NULL,
    status       VARCHAR(50) DEFAULT 'Pending',
    created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ------------------------------------------------------------
--  Table: order_details
--  One row per product inside an order (an order can hold many).
--  price is copied here so the order remembers the price paid,
--  even if the product price changes later.
--  NOTE: the table is called "order_details" (not order_items).
--
--  Both foreign keys are ON DELETE CASCADE, which means deleting
--  a product also removes it from past orders. Keep this in mind
--  before deleting products that customers have already bought.
-- ------------------------------------------------------------
CREATE TABLE order_details (
    id         INT(11) AUTO_INCREMENT PRIMARY KEY,
    order_id   INT(11) NOT NULL,
    product_id INT(11) NOT NULL,
    quantity   INT(11) NOT NULL,
    price      DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id)   REFERENCES orders(id)   ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

-- ============================================================
--  SAMPLE DATA
-- ============================================================

-- ---- Admin account ----
--   Username: admin
--   Password: admin000
-- The value below is the bcrypt hash of "admin000", created with
-- PHP's password_hash(). The login page checks it using
-- password_verify(), so the plain password is never stored.
INSERT INTO admin (username, password) VALUES
('admin', '$2y$12$qkcuX0ahrjn9qBHX5M6Tvu9EvWZ4kyCyM/WJETN8DH4Rz6tbSBw52');

-- ---- Categories ----
INSERT INTO categories (name) VALUES
('Электроника'),   -- id 1
('Одежда'),      -- id 2
('Обувь'),         -- id 3
('Аксессуары'),   -- id 4
('Книги');         -- id 5

-- ---- Products ----
-- category_id matches the ids above.
INSERT INTO products (category_id, name, description, price, stock, image) VALUES
-- Electronics
(1, 'Беспроводные наушники', 'Удобные полноразмерные беспроводные наушники с глубокими басами. Работают до 20 часов без подзарядки и подходят для музыки и звонков.', 59.99, 25, 'product1.svg'),
(1, 'Умные часы', 'Лёгкие влагостойкие часы показывают уведомления, считают шаги и измеряют пульс.', 129.99, 15, 'product2.svg'),
(1, 'Bluetooth-колонка', 'Портативная Bluetooth-колонка с насыщенным звуком и прочным корпусом. Подходит для дома и улицы.', 39.99, 40, 'product3.svg'),
(1, 'Быстрая зарядка USB-C', 'Сетевое зарядное устройство USB-C мощностью 20 Вт для быстрой зарядки телефонов, планшетов и других устройств.', 19.99, 100, 'product4.svg'),
(1, 'Беспроводная мышь', 'Эргономичная беспроводная мышь с тихими кнопками. Долго работает от батарейки и подключается без настройки.', 24.99, 60, 'product5.svg'),
-- Clothing
(2, 'Хлопковая футболка', 'Мягкая футболка классического кроя из 100% хлопка. Дышащая ткань подходит для повседневной носки.', 14.99, 80, 'product6.svg'),
(2, 'Джинсовая куртка', 'Джинсовая куртка современного кроя, которую легко сочетать с одеждой в любое время года.', 49.99, 20, 'product7.svg'),
(2, 'Толстовка с капюшоном', 'Тёплая толстовка на флисовой подкладке с карманом спереди и капюшоном на шнурке.', 34.99, 35, 'product8.svg'),
(2, 'Летнее платье', 'Лёгкое летнее платье с цветочным узором для тёплых солнечных дней.', 29.99, 25, 'product9.svg'),
-- Shoes
(3, 'Кроссовки для бега', 'Лёгкие кроссовки с амортизирующей подошвой для комфортных длительных пробежек.', 69.99, 30, 'product10.svg'),
(3, 'Кожаные ботинки', 'Прочные кожаные ботинки классического фасона для повседневной носки.', 89.99, 12, 'product11.svg'),
(3, 'Повседневные кеды', 'Удобные кеды на каждый день, которые легко сочетать с разной одеждой.', 44.99, 45, 'product12.svg'),
-- Accessories
(4, 'Кожаный кошелёк', 'Тонкий кошелёк из натуральной кожи с отделениями для карт и карманом для монет.', 24.99, 50, 'product13.svg'),
(4, 'Солнцезащитные очки', 'Солнцезащитные очки в лёгкой современной оправе с защитой от ультрафиолета.', 19.99, 40, 'product14.svg'),
(4, 'Дорожный рюкзак', 'Вместительный влагостойкий рюкзак с мягким отделением для ноутбука и множеством карманов.', 39.99, 22, 'product15.svg'),
(4, 'Классические наручные часы', 'Элегантные аналоговые часы с браслетом из нержавеющей стали.', 59.99, 18, 'product16.svg'),
-- Books
(5, 'Великий роман', 'Роман-бестселлер о приключениях, загадках и незабываемых героях.', 12.99, 70, 'product17.svg'),
(5, 'Изучаем PHP', 'Руководство для начинающих по созданию динамических сайтов на PHP и MySQL.', 27.99, 33, 'product18.svg'),
(5, 'Готовим легко', 'Более 100 простых и вкусных рецептов с пошаговыми инструкциями для домашнего приготовления.', 18.99, 28, 'product19.svg');

-- ============================================================
--  End of file
-- ============================================================
