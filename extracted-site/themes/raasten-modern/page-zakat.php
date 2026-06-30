<?php
/**
 * Template Name: Zakat Calculator Template
 */
get_header(); ?>

<div class="sahaba-container">
    <div class="sahaba-card" style="border-top-color: #27ae60;"> <h1 class="sahaba-main-title" style="color: #27ae60;"><?php the_title(); ?></h1>
        
        <div class="zakat-form-container">
            <p style="text-align: center; color: #666; margin-bottom: 20px;">اپنے مال کی کل مالیت لکھیں اور اپنی زکوٰۃ معلوم کریں۔</p>
            
            <div class="zakat-input-group">
                <label>کل نقدی اور بینک بیلنس (PKR):</label>
                <input type="number" id="cashAmount" placeholder="0.00" oninput="calculateZakat()">
            </div>

            <div class="zakat-input-group">
                <label>سونے اور چاندی کی کل مالیت (PKR):</label>
                <input type="number" id="goldAmount" placeholder="0.00" oninput="calculateZakat()">
            </div>

            <div class="zakat-result-box">
                <span class="result-label">آپ کی واجب الادا زکوٰۃ (2.5%):</span>
                <div id="zakatResult" class="result-value">0.00</div>
                <span class="currency-tag">روپے</span>
            </div>
        </div>

        <div class="sahaba-content" style="margin-top: 40px; border-top: 1px solid #eee; padding-top: 20px;">
            <?php while ( have_posts() ) : the_post(); the_content(); endwhile; ?>
        </div>
    </div>
</div>

<script>
function calculateZakat() {
    let cash = parseFloat(document.getElementById('cashAmount').value) || 0;
    let gold = parseFloat(document.getElementById('goldAmount').value) || 0;
    
    let total = cash + gold;
    let zakat = (total * 2.5) / 100;
    
    document.getElementById('zakatResult').innerText = zakat.toLocaleString('en-US', {minimumFractionDigits: 2});
}
</script>

<style>
    .zakat-form-container { background: #f9f9f9; padding: 30px; border-radius: 12px; border: 1px solid #eee; }
    .zakat-input-group { margin-bottom: 20px; }
    .zakat-input-group label { display: block; font-weight: bold; margin-bottom: 8px; color: #333; }
    .zakat-input-group input { width: 100%; padding: 12px; border: 2px solid #ddd; border-radius: 8px; font-size: 18px; outline: none; transition: 0.3s; }
    .zakat-input-group input:focus { border-color: #27ae60; }
    
    .zakat-result-box { background: #e8f5e9; padding: 25px; border-radius: 10px; text-align: center; margin-top: 30px; border: 1px solid #c8e6c9; }
    .result-label { font-size: 16px; color: #2e7d32; display: block; }
    .result-value { font-size: 32px; font-weight: bold; color: #1b5e20; margin: 10px 0; }
    .currency-tag { font-weight: bold; color: #2e7d32; }

    /* سینٹر کرنے کے لیے لازمی اسٹائلز */
    .sahaba-container { padding: 120px 20px 60px; background: #fdfdfd; direction: rtl; min-height: 80vh; display: flex; justify-content: center; }
    .sahaba-card { width: 100%; max-width: 700px; margin: 0 auto; background: #fff; padding: 40px; border-radius: 15px; box-shadow: 0 5px 20px rgba(0,0,0,0.05); }
    .sahaba-main-title { text-align: center; margin-bottom: 25px; font-family: 'Noto Nastaliq Urdu', serif; font-size: 36px; }
</style>

<?php get_footer(); ?>