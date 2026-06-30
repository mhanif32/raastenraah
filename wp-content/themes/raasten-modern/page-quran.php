<?php
/**
 * Template Name: Quran Page
 * A responsive Quran page with Arabic text, English translation, and features.
 */

get_header();
?>

<style>
  /* Quran Page Specific Styles */
  .quran-container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 20px;
  }

  .quran-header {
    text-align: center;
    margin-bottom: 30px;
    padding: 20px;
    background: linear-gradient(135deg, #1a4d2e 0%, #2d8f5e 100%);
    border-radius: 15px;
    box-shadow: 0 4px 15px rgba(26, 77, 46, 0.3);
  }

  .quran-title {
    font-size: 2.5rem;
    color: #f0fdf4;
    margin: 0 0 10px 0;
    font-family: 'Amiri', 'Traditional Arabic', serif;
  }

  .quran-description {
    font-size: 1.1rem;
    color: #d1fae5;
    margin: 0;
  }

  .quran-controls {
    display: flex;
    justify-content: center;
    gap: 20px;
    margin-top: 20px;
    flex-wrap: wrap;
  }

  .quran-select {
    padding: 12px 20px;
    font-size: 1rem;
    border: 2px solid #1a4d2e;
    border-radius: 10px;
    background: #f0fdf4;
    cursor: pointer;
    transition: all 0.3s ease;
  }

  .quran-select:hover {
    border-color: #2d8f5e;
    background: #ecfdf5;
  }

  .quran-search {
    padding: 12px 20px;
    font-size: 1rem;
    border: 2px solid #1a4d2e;
    border-radius: 10px;
    background: #f0fdf4;
    cursor: text;
    transition: all 0.3s ease;
  }

  .quran-search:focus {
    outline: none;
    border-color: #2d8f5e;
    background: #ecfdf5;
  }

  .quran-content {
    display: flex;
    gap: 30px;
    margin-top: 30px;
  }

  .quran-info-panel {
    flex: 1;
    min-width: 300px;
    background: #f8fafc;
    padding: 20px;
    border-radius: 15px;
    border: 2px solid #e2e8f0;
  }

  .quran-verse-container {
    flex: 2;
    min-width: 400px;
  }

  .verse-card {
    background: white;
    padding: 20px;
    margin-bottom: 15px;
    border-radius: 12px;
    border: 1px solid #e2e8f0;
    transition: all 0.3s ease;
  }

  .verse-card:hover {
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    border-color: #2d8f5e;
  }

  .verse-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 15px;
    padding-bottom: 10px;
    border-bottom: 1px solid #e2e8f0;
  }

  .verse-number {
    background: #1a4d2e;
    color: white;
    padding: 5px 15px;
    border-radius: 20px;
    font-weight: bold;
  }

  .bismillah {
    font-family: 'Amiri', serif;
    font-size: 1.2rem;
    color: #1a4d2e;
    text-align: right;
    margin: 0;
  }

  .arabic-text {
    font-family: 'Amiri', 'Traditional Arabic', serif;
    font-size: 1.5rem;
    line-height: 2;
    text-align: right;
    direction: rtl;
    color: #333;
    margin: 0;
    padding: 10px;
    background: #f8fafc;
    border-radius: 8px;
  }

  .translation-text {
    font-size: 1rem;
    line-height: 1.8;
    margin-top: 15px;
    padding: 15px;
    background: #f0fdf4;
    border-radius: 8px;
    border-left: 4px solid #2d8f5e;
  }

  .verse-references {
    font-size: 0.85rem;
    color: #64748b;
    margin-top: 10px;
    padding-top: 10px;
    border-top: 1px dashed #e2e8f0;
  }

  .quran-footer {
    text-align: center;
    margin-top: 50px;
    padding: 30px;
    background: #f0fdf4;
    border-radius: 15px;
  }

  /* Loading indicator */
  .quran-loading {
    display: none;
    text-align: center;
    padding: 40px;
  }

  .quran-loading.active {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 15px;
  }

  .quran-spinner {
    width: 50px;
    height: 50px;
    border: 4px solid #e2e8f0;
    border-top-color: #2d8f5e;
    border-radius: 50%;
    animation: spin 1s linear infinite;
  }

  @keyframes spin {
    to { transform: rotate(360deg); }
  }

  /* Error message */
  .quran-error {
    background: #fef2f2;
    color: #dc2626;
    padding: 15px;
    border-radius: 10px;
    border: 1px solid #fecaca;
  }

  /* Responsive */
  @media (max-width: 768px) {
    .quran-content {
      flex-direction: column;
    }
    
    .quran-title {
      font-size: 2rem;
    }
    
    .arabic-text {
      font-size: 1.2rem;
    }
  }
</style>

<div class="quran-container">
  <div class="quran-header">
    <h1 class="quran-title">القرآن الكريم</h1>
    <p class="quran-description">The Holy Quran - Read, reflect, and learn from the sacred verses</p>
    
    <div class="quran-controls">
      <select id="surah-select" class="quran-select">
        <option value="">-- Select Surah --</option>
        <!-- Options will be populated by JavaScript -->
      </select>
      
      <input 
        type="text" 
        id="verse-search" 
        class="quran-search" 
        placeholder="Search verses..."
      >
    </div>
    
    <div id="loading-indicator" class="quran-loading">
      <div class="quran-spinner"></div>
      <p>Loading Quran verses...</p>
    </div>
  </div>

  <div id="verses-container">
    <p>Loading Quran verses...</p>
  </div>

  <div class="quran-footer">
    <p>May Allah bless you with knowledge and understanding.</p>
    <p>القرآن الكريم - The Holy Quran</p>
  </div>
</div>

<script src="<?php echo get_theme_uri('assets/quran.js', get_stylesheet_directory()); ?>"></script>

<?php
get_footer();
?>