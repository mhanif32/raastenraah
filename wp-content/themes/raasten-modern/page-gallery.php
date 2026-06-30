<?php
/**
 * Template Name: Photo Gallery Template
 */
get_header(); ?>

<div class="sahaba-container">
    <div class="sahaba-card" style="border-top-color: #9b59b6;"> <h1 class="sahaba-main-title" style="color: #9b59b6;"><?php the_title(); ?></h1>
        
        <div class="photo-grid">
            <div class="gallery-item">
                <img src="https://via.placeholder.com/400x300" alt="Gallery Image">
                <div class="img-overlay">تصویر کا عنوان</div>
            </div>
            <?php while ( have_posts() ) : the_post(); the_content(); endwhile; ?>
        </div>
    </div>
</div>

<style>
    .photo-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(250px, 1fr)); gap: 15px; margin-top: 30px; }
    .gallery-item { position: relative; border-radius: 10px; overflow: hidden; height: 200px; box-shadow: 0 3px 10px rgba(0,0,0,0.1); }
    .gallery-item img { width: 100%; height: 100%; object-fit: cover; transition: 0.3s; }
    .gallery-item:hover img { transform: scale(1.1); }
    .img-overlay { position: absolute; bottom: 0; background: rgba(0,0,0,0.6); color: white; width: 100%; padding: 8px; text-align: center; font-size: 14px; }
    /* سینٹر کرنے کے لیے وہی اسٹائلز */
    .sahaba-container { padding: 120px 20px 60px; background: #fdfdfd; direction: rtl; min-height: 80vh; display: flex; justify-content: center; }
    .sahaba-card { width: 100%; max-width: 1100px; margin: 0 auto; background: #fff; padding: 40px; border-radius: 15px; box-shadow: 0 5px 20px rgba(0,0,0,0.05); }
    .sahaba-main-title { text-align: center; margin-bottom: 35px; font-family: 'Noto Nastaliq Urdu', serif; font-size: 36px; }
</style>

<?php get_footer(); ?>