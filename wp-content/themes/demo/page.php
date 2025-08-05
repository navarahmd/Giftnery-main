<?php get_header(); ?>

<nav class="breadcrumb">
    <div class="container">
        <div class="breadcrumb-container">
            <a href="<?php echo home_url(); ?>" class="breadcrumb-item"><?php _e('Home', 'mybrand'); ?></a>
            <span class="breadcrumb-separator">/</span>
            <span class="breadcrumb-current"><?php the_title(); ?></span>
        </div>
    </div>
</nav>

<main class="main-content">
    <div class="container">
        <?php while (have_posts()) : the_post(); ?>
            <article class="content-section">
                <header class="page-header">
                    <h1><?php the_title(); ?></h1>
                </header>
                
                <?php if (has_post_thumbnail()) : ?>
                    <div class="page-thumbnail">
                        <?php the_post_thumbnail('large'); ?>
                    </div>
                <?php endif; ?>
                
                <div class="page-content">
                    <?php the_content(); ?>
                </div>
            </article>
        <?php endwhile; ?>
    </div>
</main>

<?php get_footer(); ?> 