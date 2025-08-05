<?php get_header(); ?>

<main class="main-content">
    <div class="container">
        <?php if (have_posts()) : ?>
            <?php while (have_posts()) : the_post(); ?>
                <article <?php post_class('content-section'); ?> >
                    <h2><a href="<?php the_permalink(); ?>"><?php the_title(); ?></a></h2>
                    <div class="post-meta">
                        <span class="post-date"><?php echo get_the_date(); ?></span>
                        <span class="post-author"><?php _e('by', 'mybrand'); ?> <?php the_author(); ?></span>
                    </div>
                    <div class="post-excerpt">
                        <?php the_excerpt(); ?>
                    </div>
                    <a href="<?php the_permalink(); ?>" class="read-more"><?php _e('Read More', 'mybrand'); ?></a>
                </article>
            <?php endwhile; ?>
            <div class="pagination">
                <?php
                echo paginate_links(array(
                    'prev_text' => __('&laquo; Previous', 'mybrand'),
                    'next_text' => __('Next &raquo;', 'mybrand'),
                ));
                ?>
            </div>
        <?php else : ?>
            <div class="content-section">
                <h2><?php _e('No Posts Found', 'mybrand'); ?></h2>
                <p><?php _e('Sorry, no posts matched your criteria.', 'mybrand'); ?></p>
            </div>
        <?php endif; ?>
    </div>
</main>

<?php get_footer(); ?> 