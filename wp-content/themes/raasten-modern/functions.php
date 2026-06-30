<?php
function raasten_raah_setup() {
    // Add support for the title and images
    add_theme_support( 'title-tag' );
    add_theme_support( 'post-thumbnails' );
    
    // Register multiple menu locations for your grouped structure
    register_nav_menus( array(
        'primary'           => 'Main Menu',
        'islamic-teachings' => 'Islamic Teachings Group',
        'culture-society'   => 'Culture & Society Group',
        'media-gallery'     => 'Media Gallery Group',
    ) );
}
add_action( 'after_setup_theme', 'raasten_raah_setup' );

function raasten_raah_scripts() {
    // Load main style
    wp_enqueue_style( 'raasten-style', get_stylesheet_uri() );
    
    // Load a modern Urdu font for the spiritual feel
    wp_enqueue_style( 'urdu-font', 'https://fonts.googleapis.com/css2?family=Noto+Nastaliq+Urdu&display=swap' );
    
    // Load FontAwesome for the menu icons
    wp_enqueue_style( 'font-awesome', 'https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css' );
}
add_action( 'wp_enqueue_scripts', 'raasten_raah_scripts' );