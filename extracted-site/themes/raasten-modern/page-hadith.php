<?php
/**
 * Template Name: Hadith Page Template
 */
get_header(); ?>

<div class="sahaba-container"> <div class="sahaba-card" style="border-top-color: #2c3e50;"> <h1 class="sahaba-main-title" style="color: #2c3e50;"><?php the_title(); ?></h1>
        
        <div class="hadith-search-container" style="margin-bottom: 40px; text-align: center;">
            <input type="text" id="hadithSearch" placeholder="حدیث کا موضوع یا نمبر تلاش کریں..." 
                   style="padding: 12px; width: 80%; border: 1px solid #ddd; border-radius: 25px; outline: none; font-family: inherit; text-align: center;">
        </div>

        <div class="sahaba-content">
            <div class="sahaba-editor-data">
                <?php
                if ( have_posts() ) :
                    while ( have_posts() ) : the_post();
                        the_content(); 
                    endwhile;
                endif;
                ?>
            </div>
        </div>
    </div>
</div>

<style>
    /* حدیث کے مخصوص ڈیزائنز */
    .hadith-box {
        background: #fdfdfd;
        border: 1px solid #eef2f3;
        padding: 35px;
        border-radius: 15px;
        margin-bottom: 30px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.03);
    }
    .hadith-arabic {
        font-size: 30px;
        font-family: 'Amiri', serif;
        text-align: center;
        display: block;
        margin-bottom: 25px;
        line-height: 1.9;
        color: #2c3e50;
    }
    .hadith-urdu {
        font-size: 20px;
        line-height: 2.1;
        color: #34495e;
        border-right: 5px solid #2c3e50;
        padding-right: 20px;
    }
</style>

<?php get_footer(); ?>