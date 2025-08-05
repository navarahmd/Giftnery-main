<footer class="footer">
    <div class="container">
        <div class="footer-content">
            <div class="footer-section">
                <h3><?php echo get_theme_mod('footer_brand_name', get_bloginfo('name')); ?></h3>
                <p><?php echo get_theme_mod('footer_description', 'Creating amazing digital experiences since 2020. We specialize in web development, mobile apps, and digital solutions.'); ?></p>
            </div>
            <div class="footer-section">
                <h3><?php _e('Quick Links', 'mybrand'); ?></h3>
                <?php
                wp_nav_menu(array(
                    'theme_location' => 'footer',
                    'container' => false,
                    'menu_class' => 'footer-links',
                    'fallback_cb' => false
                ));
                ?>
            </div>
            <div class="footer-section">
                <h3><?php _e('Services', 'mybrand'); ?></h3>
                <p><a href="#services"><?php _e('Web Development', 'mybrand'); ?></a></p>
                <p><a href="#services"><?php _e('Mobile Apps', 'mybrand'); ?></a></p>
                <p><a href="#services"><?php _e('UI/UX Design', 'mybrand'); ?></a></p>
                <p><a href="#services"><?php _e('Digital Marketing', 'mybrand'); ?></a></p>
            </div>
            <div class="footer-section">
                <h3><?php _e('Connect', 'mybrand'); ?></h3>
                <p><a href="<?php echo get_theme_mod('social_linkedin', '#'); ?>"><?php _e('LinkedIn', 'mybrand'); ?></a></p>
                <p><a href="<?php echo get_theme_mod('social_twitter', '#'); ?>"><?php _e('Twitter', 'mybrand'); ?></a></p>
                <p><a href="<?php echo get_theme_mod('social_facebook', '#'); ?>"><?php _e('Facebook', 'mybrand'); ?></a></p>
                <p><a href="<?php echo get_theme_mod('social_instagram', '#'); ?>"><?php _e('Instagram', 'mybrand'); ?></a></p>
            </div>
        </div>
        <div class="footer-bottom">
            <p>&copy; <?php echo date('Y'); ?> <?php echo get_bloginfo('name'); ?>. <?php _e('All rights reserved.', 'mybrand'); ?></p>
        </div>
    </div>
</footer>

<?php wp_footer(); ?>
</body>
</html> 