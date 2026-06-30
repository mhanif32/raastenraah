<?php
/**
 * Template Name: Mat-Gahar Dewan Template
 */
get_header(); ?>

<div class="sahaba-container"> <div class="sahaba-card" style="border-top-color: #e91e63;"> <h1 class="sahaba-main-title" style="color: #e91e63;"><?php the_title(); ?></h1>
        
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
        border-top: 5px solid #e91e63;
    }
    
    .sahaba-main-title { 
        text-align: center; 
        margin-bottom: 35px; 
        font-family: 'Noto Nastaliq Urdu', serif; 
        font-size: 36px;
    }

    /* دیوان کے مواد کے لیے مخصوص ڈیزائن */
    .dewan-info-box {
        background: #fff5f8;
        border-right: 5px solid #e91e63;
        padding: 25px;
        margin-bottom: 30px;
        border-radius: 8px;
    }
    .dewan-title {
        font-size: 24px;
        color: #e91e63;
        font-weight: bold;
        display: block;
        margin-bottom: 15px;
        font-family: 'Noto Nastaliq Urdu', serif;
    }
</style>

<?php get_footer(); ?>