<?php get_header(); ?>

<nav class="breadcrumb">
    <div class="container">
        <div class="breadcrumb-container">
            <a href="<?php echo home_url(); ?>" class="breadcrumb-item"><?php _e('Home', 'mybrand'); ?></a>
            <span class="breadcrumb-separator">/</span>
            <a href="<?php echo get_permalink(get_option('page_for_posts')); ?>" class="breadcrumb-item"><?php _e('Blog', 'mybrand'); ?></a>
            <span class="breadcrumb-separator">/</span>
            <span class="breadcrumb-current"><?php the_title(); ?></span>
        </div>
    </div>
</nav>

<main class="main-content">
    <div class="container">
        <?php while (have_posts()) : the_post(); ?>
            <article class="content-section">
                <header class="post-header">
                    <h1><?php the_title(); ?></h1>
                    <div class="post-meta">
                        <span class="post-date"><?php echo get_the_date(); ?></span>
                        <span class="post-author"><?php _e('by', 'mybrand'); ?> <?php the_author(); ?></span>
                        <?php if (has_category()) : ?>
                            <span class="post-categories"><?php _e('in', 'mybrand'); ?> <?php the_category(', '); ?></span>
                        <?php endif; ?>
                    </div>
                </header>
                
                <?php if (has_post_thumbnail()) : ?>
                    <div class="post-thumbnail">
                        <?php the_post_thumbnail('large'); ?>
                    </div>
                <?php endif; ?>
                
                <div class="post-content">
                    <?php the_content(); ?>
                </div>
                
                <?php if (has_tag()) : ?>
                    <div class="post-tags">
                        <strong><?php _e('Tags:', 'mybrand'); ?></strong> <?php the_tags('', ', '); ?>
                    </div>
                <?php endif; ?>
                
                <div class="post-navigation">
                    <div class="nav-previous">
                        <?php previous_post_link('%link', '&larr; %title'); ?>
                    </div>
                    <div class="nav-next">
                        <?php next_post_link('%link', '%title &rarr;'); ?>
                    </div>
                </div>
                
                <?php
                // If comments are open or we have at least one comment, load up the comment template.
                if (comments_open() || get_comments_number()) :
                    comments_template();
                endif;
                ?>
            </article>
        <?php endwhile; ?>
    </div>
</main>

<?php get_footer(); ?> 