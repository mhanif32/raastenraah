<!DOCTYPE html>
<html <?php language_attributes(); ?> dir="rtl">
<head>
    <meta charset="<?php bloginfo( 'charset' ); ?>">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <link rel="icon" href="<?php echo get_template_directory_uri(); ?>/assets/images/favicon.ico" type="image/x-icon">
    
    <link href="https://fonts.googleapis.com/css2?family=Noto+Nastaliq+Urdu:wght@400;700&family=Amiri:wght@400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <?php wp_head(); ?>

    <style>
        :root {
            --primary-green: #006837;
            --accent-gold: #C90;
            --dark-green: #003d21;
        }

        body {
            margin: 0;
            font-family: 'Noto Nastaliq Urdu', serif;
            overflow-x: hidden;
            background-color: #fdfdfd;
        }

        /* 1. TOP NAVIGATION */
        .nav-container {
            background: var(--primary-green);
            border-bottom: 4px solid var(--accent-gold);
            position: fixed;
            top: 0; width: 100%; z-index: 9999;
            transition: all 0.4s ease;
            padding: 5px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-sizing: border-box;
            height: 75px;
        }

        .nav-scrolled { background: rgba(0, 104, 55, 0.98) !important; height: 65px; box-shadow: 0 5px 15px rgba(0,0,0,0.2); }

        .top-menu-list { 
            display: flex; 
            list-style: none; 
            padding: 0; 
            margin: 0; 
            height: 100%;
        }

        .top-menu-list > li { position: relative; display: flex; align-items: center; }
        
        .top-menu-list li a { 
            color: white; 
            text-decoration: none; 
            padding: 0 18px; 
            font-weight: 600; 
            display: flex;
            align-items: center;
            gap: 8px;
            height: 100%;
            transition: 0.3s;
        }

        .top-menu-list li a:hover { color: var(--accent-gold); }

        /* Dropdown Styling */
        .dropdown-content {
            display: none;
            position: absolute;
            top: 100%;
            right: 0;
            background: white;
            min-width: 240px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
            z-index: 10000;
            border-top: 3px solid var(--accent-gold);
            list-style: none;
            padding: 10px 0;
            margin: 0;
            border-radius: 0 0 10px 10px;
        }

        .dropdown-content li { width: 100%; text-align: right; }

        .dropdown-content li a { 
            color: #333 !important; 
            padding: 12px 20px !important; 
            border-bottom: 1px solid #f5f5f5; 
            font-size: 15px;
            display: block;
            height: auto;
        }

        .dropdown-content li a:hover { 
            background: #f9f9f9; 
            color: var(--primary-green) !important; 
            padding-right: 25px !important;
        }

        .top-menu-list li:hover .dropdown-content { display: block; }

        .header-logo img { height: 55px; width: auto; transition: 0.3s; }
        .nav-scrolled .header-logo img { height: 45px; }

        /* 2. NEWS TICKER - DISABLED ON MOBILE */
        .news-ticker-container {
            background: #f1c40f;
            height: 40px;
            display: none;
            direction: rtl;
            border-bottom: 2px solid #d4ac0d;
        }

        @media (min-width: 993px) {
            .news-ticker-container { display: flex; }
            .news-ticker-container { margin-top: 75px; }
            .nav-scrolled + .news-ticker-container { margin-top: 65px; }
        }

        .ticker-label {
            background: #c0392b;
            color: white;
            padding: 0 25px;
            height: 100%;
            display: flex;
            align-items: center;
            font-weight: bold;
            z-index: 10;
            box-shadow: 5px 0 15px rgba(0,0,0,0.2);
        }
        .ticker-content { flex: 1; color: #2c3e50; font-size: 16px; font-weight: bold; }

        /* 3. PARALLAX HEADER - FIXED */
        .parallax-header {
            position: relative;
            width: 100%;
            height: 380px;
            background: linear-gradient(to bottom, #004d26, #006837);
            background: url('<?php echo get_template_directory_uri(); ?>/assets/images/header_GB.png') no-repeat center bottom;
            background-size: cover;
            overflow: hidden;
            display: flex;
            justify-content: center;
        }

        .cloud-layer {
            position: absolute;
            top: 0; left: 0; width: 200%; height: 100%;
            background: url('<?php echo get_template_directory_uri(); ?>/assets/images/bg_clouds.png') repeat-x;
            opacity: 0.3;
            animation: moveClouds 120s linear infinite;
            pointer-events: none;
        }

        @keyframes moveClouds { from { background-position: 0 0; } to { background-position: -2000px 0; } }

        .mosque-grid {
            position: absolute;
            bottom: 30px; width: 100%;
            display: flex; justify-content: center;
            align-items: flex-end; z-index: 10;
        }

        .img-mosque-center { height: 280px; filter: drop-shadow(0 15px 25px rgba(0,0,0,0.4)); }

        /* 4. SIDEBAR MENU */
        .portal-side-menu {
            position: fixed; right: 20px; top: 150px;
            display: flex; flex-direction: column; gap: 10px; z-index: 4000;
        }
        .btn-item {
            width: 150px; padding: 12px 15px; color: white !important; text-align: center;
            border-radius: 12px; text-decoration: none; font-weight: bold; font-size: 14px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.15); transition: all 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            display: flex; align-items: center; justify-content: center; gap: 8px;
        }
        .btn-item:hover { transform: translateX(-10px); filter: brightness(1.1); }

        /* Mobile Adjustments */
        @media (max-width: 992px) {
            .top-menu-list { display: none; } /* Basic hidden mobile menu */
            .nav-container { padding: 5px 20px; }
            .portal-side-menu { display: none; } /* Hide sidebar on mobile for cleaner look */
            .news-ticker-container { display: none !important; } /* Always hide ticker on mobile */
        }
    </style>
</head>
<body <?php body_class(); ?>>

<nav class="nav-container" id="mainNav">
    <ul class="top-menu-list">
        <li>
            <a href="<?php echo home_url(); ?>"><i class="fa-solid fa-house"></i> اولی تاک</a>
        </li>

        <li>
            <a href="#"><i class="fa-solid fa-mosque"></i> اسلامی تعلیمات</a>
            <ul class="dropdown-content">
                <?php wp_nav_menu( array( 'theme_location' => 'islamic-teachings', 'container' => false, 'items_wrap' => '%3$s', 'fallback_cb' => false ) ); ?>
            </ul>
        </li>

        <li>
            <a href="#"><i class="fa-solid fa-earth-asia"></i> ثقافت و معاشرہ</a>
            <ul class="dropdown-content">
                <?php wp_nav_menu( array( 'theme_location' => 'culture-society', 'container' => false, 'items_wrap' => '%3$s', 'fallback_cb' => false ) ); ?>
            </ul>
        </li>

        <li>
            <a href="#"><i class="fa-solid fa-clapperboard"></i> میڈیا گیلری</a>
            <ul class="dropdown-content">
                <?php wp_nav_menu( array( 'theme_location' => 'media-gallery', 'container' => false, 'items_wrap' => '%3$s', 'fallback_cb' => false ) ); ?>
            </ul>
        </li>
    </ul>

    <div class="header-logo">
        <a href="<?php echo home_url(); ?>">
            <img src="<?php echo get_template_directory_uri(); ?>/assets/images/RaastenraahLogo.png" alt="Raasten Raah">
        </a>
    </div>
</nav>

<div class="news-ticker-container">
    <div class="ticker-label">تازہ ترین</div>
    <div class="ticker-content">
        <marquee direction="right" scrollamount="5" onmouseover="this.stop();" onmouseout="this.start();">
            <span>• رمضان المبارک کے اوقاتِ سحر و افطار جاری کر دیے گئے ہیں۔ </span>
            <span>• بلوچی لبزانک کے نئے مضامین اب دستیاب ہیں۔ </span>
            <span>• زکوٰۃ کیلکولیٹر کے ذریعے اپنی زکوٰۃ کا درست حساب لگائیں۔ </span>
            <span>• ویب سائٹ پر نئی آڈیو تلاوتیں شامل کر دی گئی ہیں۔ </span>
        </marquee>
    </div>
</div>

<header class="parallax-header" id="heroArea">
    <div class="cloud-layer"></div>
    <div class="mosque-grid">
        <div class="parallax-layer" data-depth="0.5">
            <img src="<?php echo get_template_directory_uri(); ?>/assets/images/header-01.PNG" class="img-mosque-center" alt="Main Header Image">
        </div>
    </div>
</header>

<div class="portal-side-menu">
    <a href="<?php echo site_url('/azan-o-iqamat'); ?>" class="btn-item" style="background: #e67e22;"><i class="fa-solid fa-microphone"></i> اذان و اقامت</a>
    <a href="<?php echo site_url('/prayer-times'); ?>" class="btn-item" style="background: #9b59b6;"><i class="fa-solid fa-clock"></i> نماز کے اوقات</a>
    <a href="<?php echo site_url('/zakat-calculator'); ?>" class="btn-item" style="background: #27ae60;"><i class="fa-solid fa-calculator"></i> زکوٰۃ کیلکولیٹر</a>
    <a href="<?php echo site_url('/ramadan'); ?>" class="btn-item" style="background: #d35400;"><i class="fa-solid fa-moon"></i> رمضان المبارک</a>   
</div>

<script>
// سکرول کرنے پر نیویگیشن کا رنگ تبدیل کرنا
window.addEventListener('scroll', () => {
    const nav = document.getElementById('mainNav');
    if (window.scrollY > 50) nav.classList.add('nav-scrolled');
    else nav.classList.remove('nav-scrolled');
});

// ماؤس کی حرکت کے ساتھ تصویر کا ہلنا (Parallax)
document.addEventListener('mousemove', (e) => {
    const layers = document.querySelectorAll('.parallax-layer');
    const x = (window.innerWidth - e.pageX * 2) / 100;
    const y = (window.innerHeight - e.pageY * 2) / 100;

    layers.forEach(layer => {
        const depth = layer.getAttribute('data-depth');
        layer.style.transform = `translate3d(${x * depth * 12}px, ${y * depth * 6}px, 0)`;
    });
});
</script>