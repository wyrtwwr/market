<?php
/*
 * includes/footer.php
 * ----------------------------------------------------------
 * The bottom part of every customer page: the footer and the
 * closing HTML tags. It also loads the JavaScript file.
 * ----------------------------------------------------------
 */
?>
</main><!-- /.page-content -->

<!-- ===================== FOOTER ===================== -->
<footer class="footer">
    <div class="container footer-inner">
        <div class="footer-col">
            <h3 class="logo"><span>ShopRNV</span></h3>
            <p>Ваш простой интернет-магазин электроники, одежды, обуви, аксессуаров и книг.</p>
        </div>
        <div class="footer-col">
            <h4>Быстрые ссылки</h4>
            <ul>
                <li><a href="index.php">Главная</a></li>
                <li><a href="products.php">Товары</a></li>
                <li><a href="about.php">О нас</a></li>
                <li><a href="contact.php">Контакты</a></li>
            </ul>
        </div>
        <div class="footer-col">
            <h4>Аккаунт</h4>
            <ul>
                <li><a href="login.php">Войти</a></li>
                <li><a href="register.php">Регистрация</a></li>
                <li><a href="cart.php">Корзина</a></li>
                <li><a href="account.php">Мой аккаунт</a></li>
            </ul>
        </div>
        <div class="footer-col">
            <h4>Контакты</h4>
            <p>Почта: prudneva17@gmail.com</p>
            <p>Телефон: +79204167230</p>
            <p>Дополнительная информация</p>
        </div>
    </div>
    <div class="footer-bottom">
        <p>&copy; <?php echo date('Y'); ?> ShopRNV. Учебный проект</p>
    </div>
</footer>

<script src="js/script.js"></script>
</body>
</html>
