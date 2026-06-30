<?php
/**
 * Template Name: Balochi Literature Template
 */
get_header(); ?>

<div class="sahaba-container"> <div class="sahaba-card" style="border-top-color: #c0392b;"> <h1 class="sahaba-main-title" style="color: #c0392b;"><?php the_title(); ?></h1>
        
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
        display: flex; /* مواد کو عمودی اور افقی طور پر سیٹ کرنے کے لیے */
        justify-content: center; 
    }
    
    .sahaba-card { 
        width: 100%;
        max-width: 1000px; 
        margin: 0 auto; /* افقی طور پر سینٹر کرنے کے لیے */
        background: #fff; 
        padding: 40px; 
        border-radius: 15px; 
        box-shadow: 0 5px 20px rgba(0,0,0,0.05); 
    }
    
    .sahaba-main-title { 
        text-align: center; 
        margin-bottom: 35px; 
        font-family: 'Noto Nastaliq Urdu', serif; 
        font-size: 36px;
    }

    /* بلوچی ادب کے مخصوص باکسز */
    .balochi-content-box {
        background: #fffaf0;
        border-right: 5px solid #c0392b;
        padding: 25px;
        margin-bottom: 30px;
        border-radius: 8px;
        text-align: center; /* باکس کے اندر کا ٹیکسٹ سینٹر کرنے کے لیے */
    }
</style>

<?php get_footer(); ?>