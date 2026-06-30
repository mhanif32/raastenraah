<?php
/**
 * Template Name: Contact Us Template
 */
get_header(); ?>

<div class="sahaba-container">
    <div class="sahaba-card" style="border-top-color: #3498db;"> <h1 class="sahaba-main-title" style="color: #3498db;"><?php the_title(); ?></h1>
        
        <div class="contact-grid">
            <div class="contact-form-section">
                <h3 style="margin-bottom: 20px;">ہمیں پیغام بھیجیں</h3>
                <form class="custom-contact-form">
                    <input type="text" placeholder="آپ کا نام" required>
                    <input type="email" placeholder="آپ کا ای میل" required>
                    <textarea placeholder="آپ کا پیغام" rows="5" required></textarea>
                    <button type="submit" style="background: #3498db;">پیغام بھیجیں</button>
                </form>
            </div>

            <div class="contact-info-section">
                <div class="info-item">
                    <i class="fa fa-map-marker"></i>
                    <strong>پتہ:</strong> کراچی، پاکستان
                </div>
                <div class="info-item">
                    <i class="fa fa-envelope"></i>
                    <strong>ای میل:</strong> info@example.com
                </div>
                <div class="social-links" style="margin-top: 20px;">
                    <a href="#" style="color: #3b5998;"><i class="fab fa-facebook fa-2x"></i></a>
                    <a href="#" style="color: #25d366;"><i class="fab fa-whatsapp fa-2x"></i></a>
                </div>
            </div>
        </div>
    </div>
</div>

<style>
    .contact-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 40px; margin-top: 30px; text-align: right; }
    .custom-contact-form input, .custom-contact-form textarea { width: 100%; padding: 12px; margin-bottom: 15px; border: 1px solid #ddd; border-radius: 8px; font-family: inherit; }
    .custom-contact-form button { color: white; border: none; padding: 12px 30px; border-radius: 8px; cursor: pointer; font-size: 16px; width: 100%; }
    .info-item { margin-bottom: 20px; font-size: 18px; }
    .info-item i { color: #3498db; margin-left: 10px; }
    /* سینٹر کرنے کے لیے وہی اسٹائلز */
    .sahaba-container { padding: 120px 20px 60px; background: #fdfdfd; direction: rtl; min-height: 80vh; display: flex; justify-content: center; }
    .sahaba-card { width: 100%; max-width: 900px; margin: 0 auto; background: #fff; padding: 40px; border-radius: 15px; box-shadow: 0 5px 20px rgba(0,0,0,0.05); }
    .sahaba-main-title { text-align: center; margin-bottom: 35px; font-family: 'Noto Nastaliq Urdu', serif; font-size: 36px; }
</style>

<?php get_footer(); ?>