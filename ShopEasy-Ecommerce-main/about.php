<?php
/*
 * about.php  -  ABOUT PAGE
 * A simple static information page.
 */

require_once 'config/database.php';
require_once 'includes/functions.php';
require_once 'includes/auth.php';

$page_title = 'О нас';
include 'includes/header.php';
?>

<h1 class="page-title">О ShopRDNV</h1>

<div class="text-page">
    <p>ShopRNV is a demonstration online store created as a <strong>university web
       programming project</strong>. It was built using HTML, CSS, JavaScript, PHP and
       MySQL, and runs on a local XAMPP server.</p>

    <h2>Что здесь можно делать</h2>
    <ul>
        <li>Просматривать товары по категориям или искать их по названию.</li>
        <li>Смотреть подробную информацию о каждом товаре.</li>
        <li>Добавлять товары в корзину и менять количество.</li>
        <li>Создавать аккаунт, входить и оформлять заказы.</li>
        <li>Просматривать историю заказов в аккаунте.</li>
    </ul>

    <h2>Как это работает</h2>
    <p>The website uses PHP to talk to a MySQL database. Products, categories, users
       and orders are all stored in database tables. When you place an order, it is
       saved in the database and the product stock is reduced automatically.</p>

    <p>This project is for educational purposes only. No real payments are taken and
       единственный способ оплаты — «Наложенный платёж».</p>
</div>

<?php include 'includes/footer.php'; ?>
