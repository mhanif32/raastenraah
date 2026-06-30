<footer class="modern-footer">
        <div class="footer-container">
            <div class="footer-column">
                <h3 class="footer-logo">راستیں راہ</h3>
                <p>صراطِ مستقیم کی تلاش میں آپ کا ساتھی۔ ہم قرآن، حدیث اور اسلامی تعلیمات کو جدید انداز میں آپ تک پہنچانے کے لیے کوشاں ہیں۔</p>
                <div class="contact-info">
                    <p style="margin-top: 15px; font-size: 14px; color: #f1c40f;">ای میل: info@raastenraah.com</p>
                </div>
            </div>

            <div class="footer-column">
                <div class="hadith-glass-card">
                    <h4 style="color: #f1c40f; margin-bottom: 15px;">فرمانِ نبوی ﷺ</h4>
                    <div id="daily-hadith-container">
                        <p class="hadith-text">"تم میں سے بہترین وہ ہے جو قرآن سیکھے اور اسے دوسروں کو سکھائے۔"</p>
                        <span class="hadith-ref">صحیح بخاری</span>
                    </div>
                </div>
            </div>

            <div class="footer-column">
                <h4>فوری لنکس</h4>
                <?php
                if (has_nav_menu('primary')) {
                    wp_nav_menu(array(
                        'theme_location' => 'primary',
                        'container'      => false,
                        'menu_class'     => 'footer-links',
                    ));
                }
                ?>
                
                <div class="social-icons" style="margin-top: 20px;">
                    <a href="https://facebook.com/raastenraah" class="social-btn facebook" target="_blank">
                        <i class="fa-brands fa-facebook"></i> فیس بک
                    </a>
                    <a href="#" class="social-btn whatsapp">
                        <i class="fa-brands fa-whatsapp"></i> واٹس ایپ
                    </a>
                </div>
            </div>
        </div>

        <div class="footer-bottom">
            <p>&copy; <?php echo date('Y'); ?> **Raasten Raah**. All Rights Reserved | Designed by Hanif</p>
        </div>
    </footer>

    <style>
        :root {
            --accent-gold: #f1c40f;
            --islamic-green: #003d21;
        }

        .modern-footer {
            background: var(--islamic-green);
            color: #ffffff;
            padding: 80px 0 0;
            margin-top: 50px;
            border-top: 5px solid var(--accent-gold);
            font-family: 'Noto Nastaliq Urdu', serif;
            position: relative;
            direction: rtl; /* اردو کے لیے دائیں سے بائیں */
        }

        .modern-footer::before {
            content: '';
            position: absolute;
            top: 0; left: 0; width: 100%; height: 100%;
            background: url('https://www.transparenttextures.com/patterns/islamic-art.png');
            opacity: 0.05;
            pointer-events: none;
        }

        .footer-container {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 50px;
            padding: 0 25px;
            text-align: right;
            position: relative;
            z-index: 2;
        }

        .footer-column h3, .footer-column h4 {
            color: var(--accent-gold);
            margin-bottom: 25px;
            font-size: 24px;
        }

        .footer-column p {
            line-height: 2.2;
            font-size: 16px;
            color: #e8e8e8;
        }

        .hadith-glass-card {
            background: rgba(255, 255, 255, 0.07);
            backdrop-filter: blur(12px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            padding: 25px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
        }

        .hadith-text {
            font-size: 18px;
            color: #fff;
            margin-bottom: 10px;
            line-height: 1.8;
        }

        .footer-links {
            list-style: none;
            padding: 0;
        }

        .footer-links li a {
            color: #cfcfcf;
            text-decoration: none;
            transition: 0.4s ease;
            display: inline-block;
            margin-bottom: 10px;
        }

        .footer-links li a:hover {
            color: var(--accent-gold);
            padding-right: 10px;
        }

        .social-icons {
            display: flex;
            gap: 12px;
            justify-content: flex-start;
        }

        .social-btn {
            padding: 8px 15px;
            border-radius: 5px;
            text-decoration: none;
            color: white !important;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: 0.3s;
        }

        .facebook { background: #3b5998; }
        .whatsapp { background: #25d366; }

        .footer-bottom {
            text-align: center;
            margin-top: 60px;
            padding: 20px 0;
            background: rgba(0,0,0,0.3);
            color: #999;
            font-size: 14px;
        }
    </style>

    <script>
    const hadithsList = [
        { q: "تم میں سے بہترین وہ ہے جو قرآن سیکھے اور اسے دوسروں کو سکھائے۔", r: "صحیح بخاری" },
        { q: "اعمال کا دارومدار نیتوں پر ہے۔", r: "صحیح بخاری" },
        { q: "تم میں سے بہترین وہ ہے جس کے اخلاق سب سے اچھے ہوں۔", r: "صحیح بخاری" },
        { q: "پاکیزگی نصف ایمان ہے۔", r: "صحیح مسلم" },
        { q: "سچائی نجات دلاتی ہے اور جھوٹ ہلاک کر دیتا ہے۔", r: "الحدیث" }
    ];

    function rotateHadith() {
        const dayOfYear = Math.floor((new Date() - new Date(new Date().getFullYear(), 0, 0)) / 1000 / 60 / 60 / 24);
        const index = dayOfYear % hadithsList.length;
        const container = document.getElementById('daily-hadith-container');
        if (container) {
            container.innerHTML = `
                <p class="hadith-text">"${hadithsList[index].q}"</p>
                <span style="color: #f1c40f; font-size: 14px;">— ${hadithsList[index].r}</span>
            `;
        }
    }
    rotateHadith();
    </script>

    <?php wp_footer(); ?> 
</body>
</html>