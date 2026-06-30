<?php
/**
 * Template Name: Azan o Iqamat Template
 */
get_header(); ?>

<div class="sahaba-container">
    <div class="sahaba-card" style="border-top-color: #f1c40f;"> <h1 class="sahaba-main-title" style="color: #f39c12;"><?php the_title(); ?></h1>
        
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
    /* اذان و اقامت کے لیے مخصوص ڈیزائن */
    .azan-box {
        background: #fffdf2;
        border: 2px dashed #f1c40f;
        padding: 30px;
        border-radius: 15px;
        margin-bottom: 30px;
        text-align: center;
    }
    .azan-arabic {
        font-size: 28px;
        font-family: 'Amiri', serif;
        line-height: 2;
        color: #7f8c8d;
        display: block;
        margin-bottom: 15px;
    }
    .azan-translation {
        font-size: 18px;
        color: #2c3e50;
        border-top: 1px solid #f1c40f;
        padding-top: 15px;
    }

    /* سینٹر کرنے کے لیے لازمی اسٹائلز */
    .sahaba-container { padding: 120px 20px 60px; background: #fdfdfd; direction: rtl; min-height: 80vh; display: flex; justify-content: center; }
    .sahaba-card { width: 100%; max-width: 900px; margin: 0 auto; background: #fff; padding: 40px; border-radius: 15px; box-shadow: 0 5px 20px rgba(0,0,0,0.05); }
    .sahaba-main-title { text-align: center; margin-bottom: 35px; font-family: 'Noto Nastaliq Urdu', serif; font-size: 36px; }
</style>

<?php get_footer(); ?>