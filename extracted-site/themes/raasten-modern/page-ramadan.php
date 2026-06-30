<?php
/**
 * Template Name: Ramadan Template
 */
get_header(); ?>

<div class="sahaba-container">
    <div class="sahaba-card" style="border-top-color: #e67e22;"> <h1 class="sahaba-main-title" style="color: #e67e22;"><?php the_title(); ?></h1>
        
        <div class="ramadan-duas-grid">
            <div class="dua-box">
                <strong>سحر کی دعا:</strong>
                <p class="arabic-text">وَبِصَوْمِ غَدٍ نَّوَيْتُ مِنْ شَهْرِ رَمَضَانَ</p>
            </div>
            <div class="dua-box">
                <strong>افطار کی دعا:</strong>
                <p class="arabic-text">اللَّهُمَّ إِنِّي لَكَ صُمْتُ وَبِكَ آمَنْتُ وَعَلَيْكَ تَوَكَّلْتُ وَعَلَى رِزْقِكَ أَفْطَرْتُ</p>
            </div>
        </div>

        <div class="sahaba-content">
            <div class="sahaba-editor-data">
                <?php while ( have_posts() ) : the_post(); the_content(); endwhile; ?>
            </div>
        </div>
    </div>
</div>

<style>
    /* رمضان ٹیبل اور دعاؤں کے لیے مخصوص اسٹائلز */
    .ramadan-table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 25px;
        background: #fff;
        border-radius: 10px;
        overflow-x: auto;
        display: block;
    }
    .ramadan-table th { background-color: #e67e22; color: white; padding: 12px; font-size: 16px; }
    .ramadan-table td { padding: 12px; text-align: center; border-bottom: 1px solid #eee; font-size: 15px; }
    .ramadan-table tr:nth-child(even) { background-color: #fff9f4; }

    .ramadan-duas-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 20px;
        margin-bottom: 30px;
    }
    .dua-box {
        background: #fff3e0;
        padding: 20px;
        border-radius: 12px;
        border-right: 5px solid #e67e22;
        text-align: center;
    }
    .arabic-text {
        font-family: 'Amiri', serif;
        font-size: 22px;
        margin-top: 10px;
        color: #333;
        line-height: 1.6;
    }

    /* سینٹر کرنے کے لیے لازمی اسٹائلز */
    .sahaba-container { padding: 120px 20px 60px; background: #fdfdfd; direction: rtl; min-height: 80vh; display: flex; justify-content: center; }
    .sahaba-card { width: 100%; max-width: 900px; margin: 0 auto; background: #fff; padding: 40px; border-radius: 15px; box-shadow: 0 5px 20px rgba(0,0,0,0.05); }
    .sahaba-main-title { text-align: center; margin-bottom: 25px; font-family: 'Noto Nastaliq Urdu', serif; font-size: 36px; }
</style>

<?php get_footer(); ?>