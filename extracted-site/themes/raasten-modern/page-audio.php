<?php
/**
 * Template Name: Audio Gallery Template
 */
get_header(); ?>

<div class="sahaba-container">
    <div class="sahaba-card" style="border-top-color: #1abc9c;"> <h1 class="sahaba-main-title" style="color: #1abc9c;"><?php the_title(); ?></h1>
        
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
    /* آڈیو پلیئر لسٹ کے لیے مخصوص ڈیزائن */
    .audio-list { margin-top: 30px; }
    .audio-item { 
        background: #f8f9fa; 
        padding: 20px; 
        border-radius: 10px; 
        margin-bottom: 15px; 
        display: flex; 
        flex-direction: column; 
        gap: 10px;
        border-right: 5px solid #1abc9c;
    }
    .audio-info { font-weight: bold; color: #333; font-size: 18px; }
    .audio-player { width: 100%; height: 40px; }
    
    /* سینٹر کرنے کے لیے لازمی اسٹائلز */
    .sahaba-container { padding: 120px 20px 60px; background: #fdfdfd; direction: rtl; min-height: 80vh; display: flex; justify-content: center; }
    .sahaba-card { width: 100%; max-width: 1000px; margin: 0 auto; background: #fff; padding: 40px; border-radius: 15px; box-shadow: 0 5px 20px rgba(0,0,0,0.05); }
    .sahaba-main-title { text-align: center; margin-bottom: 35px; font-family: 'Noto Nastaliq Urdu', serif; font-size: 36px; }
</style>

<?php get_footer(); ?>