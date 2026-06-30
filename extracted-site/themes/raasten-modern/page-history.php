<?php
/**
 * Template Name: History Page Template
 */
get_header(); ?>

<div class="sahaba-container"> <div class="sahaba-card" style="border-top-color: #8e44ad;"> <h1 class="sahaba-main-title" style="color: #8e44ad;"><?php the_title(); ?></h1>
        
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
    /* ہم وہی کلاسز استعمال کر رہے ہیں جو آپ کی style.css میں پہلے سے موجود ہیں */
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
        border-top: 5px solid #8e44ad; 
    }
    
    .sahaba-main-title { 
        text-align: center; 
        margin-bottom: 35px; 
        font-family: 'Noto Nastaliq Urdu', serif; 
        font-size: 36px;
    }

    /* ٹائم لائن ڈیزائن جو سینٹرڈ کارڈ کے اندر کام کرے گا */
    .history-timeline {
        position: relative;
        padding-right: 40px;
        border-right: 2px solid #8e44ad;
        margin-top: 30px;
        text-align: right;
    }
</style>

<?php get_footer(); ?>