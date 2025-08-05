<?php
// Theme Setup
function mybrand_setup() {
    // Add theme support
    add_theme_support('title-tag');
    add_theme_support('post-thumbnails');
    add_theme_support('custom-logo');
    add_theme_support('html5', array('search-form', 'comment-form', 'comment-list', 'gallery', 'caption'));
    add_theme_support('customize-selective-refresh-widgets');
    
    // Register navigation menus
    register_nav_menus(array(
        'primary' => __('Primary Menu', 'mybrand'),
        'footer' => __('Footer Menu', 'mybrand'),
    ));
    
    // Add image sizes
    add_image_size('hero-image', 1200, 600, true);
    add_image_size('card-image', 400, 250, true);
}
add_action('after_setup_theme', 'mybrand_setup');

// Enqueue scripts and styles
function mybrand_scripts() {
    wp_enqueue_style('mybrand-style', get_template_directory_uri() . '/css/styles.css', array(), '1.0.0');
    wp_enqueue_script('mybrand-script', get_template_directory_uri() . '/js/script.js', array(), '1.0.0', true);
}
add_action('wp_enqueue_scripts', 'mybrand_scripts');

// Customizer settings
function mybrand_customize_register($wp_customize) {
    // Hero Section
    $wp_customize->add_section('hero_section', array(
        'title' => __('Hero Section', 'mybrand'),
        'priority' => 30,
    ));
    
    $wp_customize->add_setting('hero_title', array(
        'default' => 'Welcome to My Website',
        'sanitize_callback' => 'sanitize_text_field',
    ));
    
    $wp_customize->add_control('hero_title', array(
        'label' => __('Hero Title', 'mybrand'),
        'section' => 'hero_section',
        'type' => 'text',
    ));
    
    $wp_customize->add_setting('hero_subtitle', array(
        'default' => 'This is a complete responsive website with mobile-friendly navigation.',
        'sanitize_callback' => 'sanitize_textarea_field',
    ));
    
    $wp_customize->add_control('hero_subtitle', array(
        'label' => __('Hero Subtitle', 'mybrand'),
        'section' => 'hero_section',
        'type' => 'textarea',
    ));
    
    // Footer Section
    $wp_customize->add_section('footer_section', array(
        'title' => __('Footer Settings', 'mybrand'),
        'priority' => 40,
    ));
    
    $wp_customize->add_setting('footer_brand_name', array(
        'default' => get_bloginfo('name'),
        'sanitize_callback' => 'sanitize_text_field',
    ));
    
    $wp_customize->add_control('footer_brand_name', array(
        'label' => __('Footer Brand Name', 'mybrand'),
        'section' => 'footer_section',
        'type' => 'text',
    ));
    
    $wp_customize->add_setting('footer_description', array(
        'default' => 'Creating amazing digital experiences since 2020.',
        'sanitize_callback' => 'sanitize_textarea_field',
    ));
    
    $wp_customize->add_control('footer_description', array(
        'label' => __('Footer Description', 'mybrand'),
        'section' => 'footer_section',
        'type' => 'textarea',
    ));
    
    // Social Media Links
    $social_platforms = array('linkedin', 'twitter', 'facebook', 'instagram');
    
    foreach ($social_platforms as $platform) {
        $wp_customize->add_setting("social_{$platform}", array(
            'default' => '#',
            'sanitize_callback' => 'esc_url_raw',
        ));
        
        $wp_customize->add_control("social_{$platform}", array(
            'label' => ucfirst($platform) . ' URL',
            'section' => 'footer_section',
            'type' => 'url',
        ));
    }
}
add_action('customize_register', 'mybrand_customize_register');

// Add custom CSS for post meta
function mybrand_custom_css() {
    echo '<style>
        .post-meta {
            color: #666;
            font-size: 0.9rem;
            margin-bottom: 1rem;
        }
        .post-meta span {
            margin-right: 1rem;
        }
        .read-more {
            display: inline-block;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 0.5rem 1rem;
            text-decoration: none;
            border-radius: 5px;
            margin-top: 1rem;
            transition: transform 0.3s ease;
        }
        .read-more:hover {
            transform: translateY(-2px);
            color: white;
        }
        .pagination {
            text-align: center;
            margin: 2rem 0;
        }
        .pagination .page-numbers {
            display: inline-block;
            padding: 0.5rem 1rem;
            margin: 0 0.25rem;
            background: #f8f9fa;
            color: #333;
            text-decoration: none;
            border-radius: 5px;
            transition: background 0.3s ease;
        }
        .pagination .current,
        .pagination .page-numbers:hover {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .footer-links {
            list-style: none;
            padding: 0;
        }
        .footer-links li {
            margin-bottom: 0.5rem;
        }
        .footer-links a {
            color: #ccc;
            text-decoration: none;
        }
        .footer-links a:hover {
            color: white;
        }
    </style>';
}
add_action('wp_head', 'mybrand_custom_css');

// Fallback menu for navigation
function mybrand_fallback_menu() {
    echo '<ul class="nav-links" id="navLinks">';
    echo '<li><a href="' . home_url() . '">' . __('Home', 'mybrand') . '</a></li>';
    echo '<li><a href="#about">' . __('About', 'mybrand') . '</a></li>';
    echo '<li><a href="#services">' . __('Services', 'mybrand') . '</a></li>';
    echo '<li><a href="#contact">' . __('Contact', 'mybrand') . '</a></li>';
    echo '</ul>';
}
?> 