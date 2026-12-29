<?php
/*
 * index.php  -  HOME PAGE
 * ----------------------------------------------------------
 * Shows a hero banner, the product categories, a few featured
 * products and a short about section.
 * ----------------------------------------------------------
 */

// 1) Load the database connection and helper files.
require_once 'config/database.php';
require_once 'includes/functions.php';
require_once 'includes/auth.php';

// 2) Get the categories (for the "Shop by Category" section).
$categories = $conn->query("SELECT * FROM categories ORDER BY name");

// 3) Get up to 8 featured products (newest first).
//    We JOIN categories so each product also knows its category name.
$featured = $conn->query(
    "SELECT p.*, c.name AS category_name
     FROM products p
     LEFT JOIN categories c ON p.category_id = c.id
     ORDER BY p.id DESC
     LIMIT 8"
);

$page_title = 'Главная';
include 'includes/header.php';
?>

<!-- ===================== HERO / BANNER ===================== -->
<section class="hero">
    <div class="hero-text">
        <h1>Покупайте умнее, <span>а не сложнее</span></h1>
        <p>Открывайте отличные товары по выгодным ценам. Электроника, одежда, обувь,
           аксессуары и книги — всё в одном удобном магазине.</p>
        <a href="products.php" class="btn btn-large">Перейти к покупкам</a>
    </div>
</section>

<!-- ===================== CATEGORIES ===================== -->
<section id="categories" class="section">
    <h2 class="section-title">Категории товаров</h2>
    <div class="category-grid">
        <?php while ($cat = $categories->fetch_assoc()): ?>
            <!-- Clicking a category opens the products page filtered by it -->
            <a href="products.php?category=<?php echo (int)$cat['id']; ?>" class="category-card">
                <span class="category-icon">&#128717;</span>
                <span class="category-title"><?php echo e($cat['name']); ?></span>
            </a>
        <?php endwhile; ?>
    </div>
</section>

<!-- ===================== FEATURED PRODUCTS ===================== -->
<section class="section">
    <h2 class="section-title">Избранные товары</h2>
    <div class="product-grid">
        <?php while ($product = $featured->fetch_assoc()): ?>
            <?php render_product_card($product); // shared card layout ?>
        <?php endwhile; ?>
    </div>
    <div class="center">
        <a href="products.php" class="btn btn-outline">Все товары</a>
    </div>
</section>

<!-- ===================== SHORT ABOUT ===================== -->
<section class="section about-strip">
    <div class="about-strip-inner">
        <h2>О ShopEasy</h2>
        <p>ShopEasy — демонстрационный интернет-магазин, созданный в рамках учебного проекта.
           Здесь показана работа настоящего интернет-магазина: просмотр товаров, добавление в
           корзину, создание аккаунта и оформление заказов на PHP и MySQL.</p>
        <a href="about.php" class="btn btn-outline">Узнать больше</a>
    </div>
</section>

<?php include 'includes/footer.php'; ?>
