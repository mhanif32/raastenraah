<?php
/**
 * Template Name: Web Media Gallery Template
 */
get_header(); ?>

<div class="sahaba-container">
    <div class="sahaba-card" style="border-top-color: #f39c12;"> <h1 class="sahaba-main-title" style="color: #f39c12;"><?php the_title(); ?></h1>
        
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
    /* ویب میڈیا گرڈ ڈیزائن */
    .video-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
        gap: 25px;
        margin-top: 30px;
    }
    .video-item {
        background: #fff;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        border-bottom: 4px solid #f39c12;
    }
    .video-wrapper {
        position: relative;
        padding-bottom: 56.25%; /* 16:9 Aspect Ratio */
        height: 0;
    }
    .video-wrapper iframe {
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
    }
    .video-caption {
        padding: 15px;
        text-align: center;
        font-weight: bold;
        color: #333;
        font-size: 16px;
    }

    /* سینٹر کرنے کے لیے لازمی اسٹائلز */
    .sahaba-container { padding: 120px 20px 60px; background: #fdfdfd; direction: rtl; min-height: 80vh; display: flex; justify-content: center; }
    .sahaba-card { width: 100%; max-width: 1100px; margin: 0 auto; background: #fff; padding: 40px; border-radius: 15px; box-shadow: 0 5px 20px rgba(0,0,0,0.05); }
    .sahaba-main-title { text-align: center; margin-bottom: 35px; font-family: 'Noto Nastaliq Urdu', serif; font-size: 36px; }
</style>

<?php get_footer(); ?>