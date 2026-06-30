<?php
/**
 * Template Name: Imma Page Template
 */
get_header(); ?>

<div class="sahaba-container"> <div class="sahaba-card"> <h1 class="sahaba-main-title"><?php the_title(); ?></h1>
        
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
    /* اگر آپ نے CSS پہلے نہیں لکھی تو یہ لازمی شامل کریں */
    .sahaba-container { padding: 120px 20px 60px; background: #fdfdfd; direction: rtl; min-height: 80vh; }
    .sahaba-card { max-width: 1000px; margin: 0 auto; background: #fff; padding: 40px; border-radius: 15px; box-shadow: 0 5px 20px rgba(0,0,0,0.05); border-top: 5px solid #e67e22; }
    .sahaba-main-title { text-align: center; color: #e67e22; margin-bottom: 35px; font-family: 'Noto Nastaliq Urdu', serif; font-size: 36px; }
    
    /* ایڈیٹر کے اندر موجود پروفائلز کے لیے */
    .sahaba-profile { background: #f9f9f9; border: 1px solid #eee; padding: 25px; border-radius: 12px; margin-bottom: 30px; }
    .sahaba-info h2 { color: #2c3e50; margin-top: 0; font-size: 24px; border-bottom: 2px solid #e67e22; display: inline-block; padding-bottom: 5px; }
</style>

<?php get_footer(); ?>