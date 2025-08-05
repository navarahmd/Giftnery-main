<!DOCTYPE html>
<html <?php language_attributes(); ?>>
<head>
    <meta charset="<?php bloginfo('charset'); ?>">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php wp_title('|', true, 'right'); ?></title>
    <?php wp_head(); ?>
</head>
<body <?php body_class(); ?>>
<?php wp_body_open(); ?>

<header class="header">
    <div class="container">
        <nav class="nav">
            <a href="<?php echo home_url(); ?>" class="logo">
                <?php echo get_theme_mod('site_logo_text', get_bloginfo('name')); ?>
            </a>
            <button class="mobile-menu-btn" id="mobileMenuBtn">
                <span></span>
                <span></span>
                <span></span>
            </button>
            <?php
            wp_nav_menu(array(
                'theme_location' => 'primary',
                'container' => false,
                'menu_class' => 'nav-links',
                'menu_id' => 'navLinks',
                'fallback_cb' => 'mybrand_fallback_menu'
            ));
            ?>
        </nav>
    </div>
</header>

<?php
?> 