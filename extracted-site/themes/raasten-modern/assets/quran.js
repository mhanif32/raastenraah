/**
 * Quran Functionality Script
 * Handles Quran verse fetching and display
 */

// Quran API endpoint for fetching verses
const QURAN_API_BASE = 'https://api.alquran.cloud/v1';

/**
 * Fetch Quran verses from API
 * @param {number} surah - Surah number (1-119)
 * @returns {Promise<Object>} - Parsed JSON response
 */
async function quran_fetch_from_api(surah = 1) {
  try {
    const url = `${QURAN_API_BASE}/surah/${surah}?language=en`;
    const response = await fetch(url);
    
    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }
    
    const data = await response.json();
    
    // Transform the data to a more usable format
    const verses = data.data.map(verse => ({
      id: verse.numberInSurah,
      text: verse.text,
      numberInSurah: verse.numberInSurah,
      bismillah: verse.bismillah
    }));
    
    return {
      success: true,
      surahNumber: data.number,
      surahName: data.englishName,
      verses,
      totalVerses: data.data.length
    };
  } catch (error) {
    console.error('Error fetching Quran verses:', error);
    return {
      success: false,
      error: error.message
    };
  }
}

/**
 * Fetch multiple surahs with their verses
 * @param {Array<number>} surahNumbers - Array of surah numbers
 * @returns {Promise<Object[]>} - Array of surah data
 */
async function fetchMultipleSurahs(surahNumbers) {
  try {
    const promises = surahNumbers.map(surahNumber => 
      fetch(`${QURAN_API_BASE}/surah/${surahNumber}?language=en`).then(res => res.json())
    );
    
    const results = await Promise.all(promises);
    return results;
  } catch (error) {
    console.error('Error fetching multiple surahs:', error);
    return [];
  }
}

/**
 * Format Arabic text with proper styling
 * @param {string} text - Arabic text to format
 * @returns {string} - Formatted HTML
 */
function formatArabicText(text) {
  if (!text) return '';
  
  // Escape HTML entities to prevent XSS
  const escapedText = text
    .replace(/&/g, '&')
    .replace(/</g, '<')
    .replace(/>/g, '>')
    .replace(/"/g, '"')
    .replace(/'/g, '&#039;');
  
  // Split by line breaks and wrap each line in a span for styling
  const lines = escapedText.split('\n');
  return lines.map(line => `<span class="arabic-text">${line}</span>`).join('\n');
}

/**
 * Initialize Quran page
 */
document.addEventListener('DOMContentLoaded', function() {
  // Initialize Quran functionality
  initializeQuran();
});

/**
 * Initialize Quran page elements
 */
function initializeQuran() {
  const surahSelect = document.querySelector('#surah-select');
  const versesContainer = document.querySelector('#verses-container');
  const searchInput = document.querySelector('#verse-search');
  
  if (surahSelect && versesContainer) {
    // Set default surah
    surahSelect.addEventListener('change', function(e) {
      const surahNumber = parseInt(e.target.value);
      loadSurah(surahNumber);
    });
    
    // Handle verse search
    if (searchInput) {
      searchInput.addEventListener('input', debounce(handleSearch, 300));
    }
    
    // Load default surah on init
    const defaultSurah = surahSelect.options[surahSelect.selectedIndex]?.value;
    if (defaultSurah) {
      loadSurah(parseInt(defaultSurah));
    }
  }
}

/**
 * Load a specific surah
 * @param {number} surahNumber - Surah number to load
 */
function loadSurah(surahNumber) {
  const versesContainer = document.querySelector('#verses-container');
  const surahTitle = document.querySelector('#surah-title');
  const loadingIndicator = document.querySelector('#loading-indicator');
  
  if (!versesContainer) return;
  
  // Show loading indicator
  if (loadingIndicator) {
    loadingIndicator.textContent = 'Loading Quran verses...';
    loadingIndicator.style.display = 'flex';
  }
  
  // Fetch surah data
  quran_fetch_from_api(surahNumber).then(data => {
    if (loadingIndicator) {
      loadingIndicator.style.display = 'none';
    }
    
    if (!data.success) {
      versesContainer.innerHTML = '<p class="error">Failed to load surah. Please try again later.</p>';
      return;
    }
    
    // Update surah title
    if (surahTitle) {
      surahTitle.textContent = `سورة ${data.surahName} (${data.surahNumber})`;
    }
    
    // Display verses
    displayVerses(data.verses);
  });
}

/**
 * Display verses in the container
 * @param {Array} verses - Array of verse objects
 */
function displayVerses(verses) {
  const versesContainer = document.querySelector('#verses-container');
  
  if (!versesContainer) return;
  
  let html = '<div class="verses-grid">';
  
  verses.forEach(verse => {
    html += `
      <div class="verse-card" data-verse-id="${verse.id}">
        <div class="verse-header">
          <span class="verse-number">#${verse.numberInSurah}</span>
          ${verse.bismillah ? `<div class="bismillah">${verse.bismillah}</div>` : ''}
        </div>
        <div class="verse-text">${formatArabicText(verse.text)}</div>
      </div>
    `;
  });
  
  html += '</div>';
  
  versesContainer.innerHTML = html;
}

/**
 * Handle search input
 */
function handleSearch() {
  const searchInput = document.querySelector('#verse-search');
  const verses = document.querySelectorAll('.verse-card');
  const searchTerm = searchInput.value.toLowerCase();
  
  verses.forEach(verse => {
    const verseText = verse.textContent.toLowerCase();
    if (verseText.includes(searchTerm)) {
      verse.style.display = 'block';
    } else {
      verse.style.display = 'none';
    }
  });
}

/**
 * Debounce utility function
 */
function debounce(func, wait) {
  let timeout;
  return function executedFunction(...args) {
    const later = () => {
      clearTimeout(timeout);
      func(...args);
    };
    clearTimeout(timeout);
    timeout = setTimeout(later, wait);
  };
}

/**
 * Handle keyboard shortcuts
 */
function setupKeyboardShortcuts() {
  document.addEventListener('keydown', function(e) {
    // Ctrl/Cmd + K to focus search
    if ((e.ctrlKey || e.metaKey) && e.key === 'k') {
      e.preventDefault();
      const searchInput = document.querySelector('#verse-search');
      if (searchInput) {
        searchInput.focus();
      }
    }
    
    // Escape to clear search
    if (e.key === 'Escape') {
      const searchInput = document.querySelector('#verse-search');
      if (searchInput) {
        searchInput.value = '';
        handleSearch();
      }
    }
  });
}

// Setup keyboard shortcuts on document ready
if (document.readyState === 'loading') {
  document.addEventListener('DOMContentLoaded', setupKeyboardShortcuts);
} else {
  setupKeyboardShortcuts();
}