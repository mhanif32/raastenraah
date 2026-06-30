<?php
/**
 * Template Name: Kagdo Karaach Template
 */
get_header(); ?>

<div class="sahaba-container"> <div class="sahaba-card" style="border-top-color: #27ae60;"> <h1 class="sahaba-main-title" style="color: #27ae60;"><?php the_title(); ?></h1>
        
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
    /* سینٹر کرنے کے لیے لازمی اسٹائلز */
    .sahaba-container { 
        padding: 120px 20px 60px; 
        background: #fdfdfd; 
        direction: rtl; 
        min-height: 80vh; 
        display: flex; 
        justify-content: center; 
    }
    
    .sahaba-card { 
        width: 100%;
        max-width: 1000px; 
        margin: 0 auto; 
        background: #fff; 
        padding: 40px; 
        border-radius: 15px; 
        box-shadow: 0 5px 20px rgba(0,0,0,0.05); 
        border-top: 5px solid #27ae60;
    }
    
    .sahaba-main-title { 
        text-align: center; 
        margin-bottom: 35px; 
        font-family: 'Noto Nastaliq Urdu', serif; 
        font-size: 36px;
    }

    /* مقامی مواد کے لیے باکس ڈیزائن */
    .kagdo-info-box {
        background: #f0f9f4;
        border-right: 5px solid #27ae60;
        padding: 25px;
        margin-bottom: 30px;
        border-radius: 8px;
    }
    .kagdo-title {
        font-size: 24px;
        color: #27ae60;
        font-weight: bold;
        display: block;
        margin-bottom: 15px;
    }
</style>

<?php get_footer(); ?>