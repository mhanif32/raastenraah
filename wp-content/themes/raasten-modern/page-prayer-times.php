<?php
/**
 * Template Name: Prayer Times Template
 */
get_header(); ?>

<div class="sahaba-container">
    <div class="sahaba-card" style="border-top-color: #9b59b6;"> <h1 class="sahaba-main-title" style="color: #9b59b6;"><?php the_title(); ?></h1>
        
        <div class="prayer-location-tag">کراچی اور گردونواح کے لیے</div>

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
    /* نماز کے اوقات کا ٹیبل ڈیزائن */
    .prayer-table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 25px;
        background: #fff;
        border-radius: 10px;
        overflow: hidden;
        box-shadow: 0 4px 15px rgba(0,0,0,0.05);
    }
    .prayer-table th {
        background-color: #9b59b6;
        color: white;
        padding: 15px;
        font-size: 18px;
        text-align: center;
    }
    .prayer-table td {
        padding: 15px;
        text-align: center;
        border-bottom: 1px solid #eee;
        font-size: 17px;
        font-weight: 500;
    }
    .prayer-table tr:hover { background-color: #f8f4fb; }
    
    .prayer-location-tag {
        text-align: center;
        background: #f3e5f5;
        color: #9b59b6;
        padding: 8px 20px;
        border-radius: 20px;
        width: fit-content;
        margin: -10px auto 30px;
        font-weight: bold;
    }

    /* سینٹر کرنے کے لیے لازمی اسٹائلز */
    .sahaba-container { padding: 120px 20px 60px; background: #fdfdfd; direction: rtl; min-height: 80vh; display: flex; justify-content: center; }
    .sahaba-card { width: 100%; max-width: 800px; margin: 0 auto; background: #fff; padding: 40px; border-radius: 15px; box-shadow: 0 5px 20px rgba(0,0,0,0.05); }
    .sahaba-main-title { text-align: center; margin-bottom: 25px; font-family: 'Noto Nastaliq Urdu', serif; font-size: 36px; }
</style>

<?php get_footer(); ?>