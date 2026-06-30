<?php
/**
 * Template Name: Tafseer Page Template
 */
get_header(); ?>

<div class="tafseer-container">
    <div class="tafseer-card">
        <h1 class="tafseer-main-title"><?php the_title(); ?></h1>
        
        <div class="tafseer-filter">
            <input type="text" placeholder="سورہ یا آیت نمبر تلاش کریں..." class="tafseer-search">
            <button class="tafseer-btn">تلاش کریں</button>
        </div>

        <div class="tafseer-content">
            <div class="tafseer-editor-data">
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
    .tafseer-container { padding: 120px 20px 60px; background: #f0f2f5; direction: rtl; }
    .tafseer-card { max-width: 1000px; margin: 0 auto; background: #fff; padding: 40px; border-radius: 15px; box-shadow: 0 5px 25px rgba(0,0,0,0.08); border-right: 8px solid #b3966a; }
    .tafseer-main-title { text-align: center; color: #16a085; margin-bottom: 30px; font-family: 'Noto Nastaliq Urdu', serif; }
    
    /* ایڈیٹر کے مواد کی سٹائلنگ */
    .tafseer-editor-data { font-size: 19px; line-height: 2.2; color: #333; }
    
    .tafseer-filter { display: flex; gap: 10px; margin-bottom: 40px; justify-content: center; }
    .tafseer-search { padding: 12px; width: 60%; border: 1px solid #ddd; border-radius: 5px; font-family: inherit; }
    .tafseer-btn { background: #16a085; color: white; border: none; padding: 10px 25px; border-radius: 5px; cursor: pointer; }

    /* یہ کلاسز آپ ایڈیٹر میں HTML بلاک کے اندر استعمال کر سکتے ہیں */
    .tafseer-box { background: #fdfdfd; border: 1px solid #eee; padding: 30px; border-radius: 12px; margin-bottom: 20px; }
    .ayat-display { text-align: center; border-bottom: 2px dashed #eee; padding-bottom: 20px; margin-bottom: 20px; }
    .arabic-text { font-size: 30px; color: #333; font-family: 'Amiri', serif; }
    .tafseer-text h3 { color: #b3966a; margin-bottom: 15px; font-size: 22px; }
    .tafseer-text p { font-size: 18px; line-height: 2.2; color: #444; text-align: justify; }
    .tafseer-reference { margin-top: 20px; font-size: 14px; color: #888; border-top: 1px solid #eee; padding-top: 10px; }
</style>

<?php get_footer(); ?>