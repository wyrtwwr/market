-- Обновление стандартного каталога в существующей базе.
-- Сравнение с исходным текстом сохраняет изменённые вручную поля.
SET NAMES utf8mb4;
START TRANSACTION;

UPDATE categories SET name = 'Электроника' WHERE CAST(name AS BINARY) = 'Electronics';
UPDATE categories SET name = 'Одежда' WHERE CAST(name AS BINARY) = 'Clothing';
UPDATE categories SET name = 'Обувь' WHERE CAST(name AS BINARY) = 'Shoes';
UPDATE categories SET name = 'Аксессуары' WHERE CAST(name AS BINARY) = 'Accessories';
UPDATE categories SET name = 'Книги' WHERE CAST(name AS BINARY) = 'Books';

UPDATE products SET name = 'Беспроводные наушники'
WHERE image = 'product1.svg' AND CAST(name AS BINARY) = 'Wireless Headphones';
UPDATE products SET description = 'Удобные полноразмерные беспроводные наушники с глубокими басами. Работают до 20 часов без подзарядки и подходят для музыки и звонков.'
WHERE image = 'product1.svg' AND CAST(description AS BINARY) = 'Comfortable over-ear wireless headphones with deep bass and 20-hour battery life. Perfect for music and calls.';

UPDATE products SET name = 'Умные часы'
WHERE image = 'product2.svg' AND CAST(name AS BINARY) = 'Smart Watch';
UPDATE products SET description = 'Лёгкие влагостойкие часы показывают уведомления, считают шаги и измеряют пульс.'
WHERE image = 'product2.svg' AND CAST(description AS BINARY) = 'Track your steps, heart rate and notifications with this sleek smart watch. Water resistant and lightweight.';

UPDATE products SET name = 'Bluetooth-колонка'
WHERE image = 'product3.svg' AND CAST(name AS BINARY) = 'Bluetooth Speaker';
UPDATE products SET description = 'Портативная Bluetooth-колонка с насыщенным звуком и прочным корпусом. Подходит для дома и улицы.'
WHERE image = 'product3.svg' AND CAST(description AS BINARY) = 'Portable Bluetooth speaker with rich sound and a rugged design. Great for indoor and outdoor use.';

UPDATE products SET name = 'Быстрая зарядка USB-C'
WHERE image = 'product4.svg' AND CAST(name AS BINARY) = 'USB-C Fast Charger';
UPDATE products SET description = 'Сетевое зарядное устройство USB-C мощностью 20 Вт для быстрой зарядки телефонов, планшетов и других устройств.'
WHERE image = 'product4.svg' AND CAST(description AS BINARY) = '20W USB-C wall charger that quickly powers up phones, tablets and other devices.';

UPDATE products SET name = 'Беспроводная мышь'
WHERE image = 'product5.svg' AND CAST(name AS BINARY) = 'Wireless Mouse';
UPDATE products SET description = 'Эргономичная беспроводная мышь с тихими кнопками. Долго работает от батарейки и подключается без настройки.'
WHERE image = 'product5.svg' AND CAST(description AS BINARY) = 'Ergonomic wireless mouse with silent clicks and a long-lasting battery. Plug and play.';

UPDATE products SET name = 'Хлопковая футболка'
WHERE image = 'product6.svg' AND CAST(name AS BINARY) = 'Cotton T-Shirt';
UPDATE products SET description = 'Мягкая футболка классического кроя из 100% хлопка. Дышащая ткань подходит для повседневной носки.'
WHERE image = 'product6.svg' AND CAST(description AS BINARY) = 'Soft 100% cotton t-shirt available in a classic fit. Breathable and comfortable for daily wear.';

UPDATE products SET name = 'Джинсовая куртка'
WHERE image = 'product7.svg' AND CAST(name AS BINARY) = 'Denim Jacket';
UPDATE products SET description = 'Джинсовая куртка современного кроя, которую легко сочетать с одеждой в любое время года.'
WHERE image = 'product7.svg' AND CAST(description AS BINARY) = 'Timeless denim jacket with a modern cut. A versatile layer for any season.';

UPDATE products SET name = 'Толстовка с капюшоном'
WHERE image = 'product8.svg' AND CAST(name AS BINARY) = 'Hooded Sweatshirt';
UPDATE products SET description = 'Тёплая толстовка на флисовой подкладке с карманом спереди и капюшоном на шнурке.'
WHERE image = 'product8.svg' AND CAST(description AS BINARY) = 'Cozy fleece-lined hoodie with a front pocket and adjustable drawstring hood.';

UPDATE products SET name = 'Летнее платье'
WHERE image = 'product9.svg' AND CAST(name AS BINARY) = 'Summer Dress';
UPDATE products SET description = 'Лёгкое летнее платье с цветочным узором для тёплых солнечных дней.'
WHERE image = 'product9.svg' AND CAST(description AS BINARY) = 'Light and flowy summer dress with a floral pattern. Perfect for warm sunny days.';

UPDATE products SET name = 'Кроссовки для бега'
WHERE image = 'product10.svg' AND CAST(name AS BINARY) = 'Running Shoes';
UPDATE products SET description = 'Лёгкие кроссовки с амортизирующей подошвой для комфортных длительных пробежек.'
WHERE image = 'product10.svg' AND CAST(description AS BINARY) = 'Lightweight running shoes with cushioned soles for maximum comfort on long runs.';

UPDATE products SET name = 'Кожаные ботинки'
WHERE image = 'product11.svg' AND CAST(name AS BINARY) = 'Leather Boots';
UPDATE products SET description = 'Прочные кожаные ботинки классического фасона для повседневной носки.'
WHERE image = 'product11.svg' AND CAST(description AS BINARY) = 'Durable leather boots with a classic design. Sturdy and stylish for everyday use.';

UPDATE products SET name = 'Повседневные кеды'
WHERE image = 'product12.svg' AND CAST(name AS BINARY) = 'Casual Sneakers';
UPDATE products SET description = 'Удобные кеды на каждый день, которые легко сочетать с разной одеждой.'
WHERE image = 'product12.svg' AND CAST(description AS BINARY) = 'Everyday casual sneakers that pair with any outfit. Comfortable and easy to wear.';

UPDATE products SET name = 'Кожаный кошелёк'
WHERE image = 'product13.svg' AND CAST(name AS BINARY) = 'Leather Wallet';
UPDATE products SET description = 'Тонкий кошелёк из натуральной кожи с отделениями для карт и карманом для монет.'
WHERE image = 'product13.svg' AND CAST(description AS BINARY) = 'Slim genuine leather wallet with multiple card slots and a coin pocket.';

UPDATE products SET name = 'Солнцезащитные очки'
WHERE image = 'product14.svg' AND CAST(name AS BINARY) = 'Sunglasses';
UPDATE products SET description = 'Солнцезащитные очки в лёгкой современной оправе с защитой от ультрафиолета.'
WHERE image = 'product14.svg' AND CAST(description AS BINARY) = 'UV-protection sunglasses with a lightweight frame and a modern look.';

UPDATE products SET name = 'Дорожный рюкзак'
WHERE image = 'product15.svg' AND CAST(name AS BINARY) = 'Travel Backpack';
UPDATE products SET description = 'Вместительный влагостойкий рюкзак с мягким отделением для ноутбука и множеством карманов.'
WHERE image = 'product15.svg' AND CAST(description AS BINARY) = 'Spacious water-resistant backpack with padded laptop compartment and many pockets.';

UPDATE products SET name = 'Классические наручные часы'
WHERE image = 'product16.svg' AND CAST(name AS BINARY) = 'Classic Wrist Watch';
UPDATE products SET description = 'Элегантные аналоговые часы с браслетом из нержавеющей стали.'
WHERE image = 'product16.svg' AND CAST(description AS BINARY) = 'Elegant analog wrist watch with a stainless steel strap. Simple and timeless.';

UPDATE products SET name = 'Великий роман'
WHERE image = 'product17.svg' AND CAST(name AS BINARY) = 'The Great Novel';
UPDATE products SET description = 'Роман-бестселлер о приключениях, загадках и незабываемых героях.'
WHERE image = 'product17.svg' AND CAST(description AS BINARY) = 'A best-selling fiction novel full of adventure, mystery and unforgettable characters.';

UPDATE products SET name = 'Изучаем PHP'
WHERE image = 'product18.svg' AND CAST(name AS BINARY) = 'Learn PHP Programming';
UPDATE products SET description = 'Руководство для начинающих по созданию динамических сайтов на PHP и MySQL.'
WHERE image = 'product18.svg' AND CAST(description AS BINARY) = 'A beginner-friendly guide to building dynamic websites with PHP and MySQL.';

UPDATE products SET name = 'Готовим легко'
WHERE image = 'product19.svg' AND CAST(name AS BINARY) = 'Cooking Made Easy';
UPDATE products SET description = 'Более 100 простых и вкусных рецептов с пошаговыми инструкциями для домашнего приготовления.'
WHERE image = 'product19.svg' AND CAST(description AS BINARY) = 'Over 100 simple and delicious recipes anyone can cook at home step by step.';

COMMIT;
