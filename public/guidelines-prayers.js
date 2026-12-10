(() => {
  async function fillCoreRepentance() {
    const textEl = document.getElementById('guidelines-core-text');
    const noteEl = document.getElementById('guidelines-core-note');
    const lib = window.PrayerLibrary;
    if (!textEl || !lib?.getCorePrayer) return;

    const lang = document.getElementById('language-select')?.value || lib.currentLang || 'en';
    let prayer = null;
    try {
      prayer = await lib.getCorePrayer(lang);
    } catch (err) {
      console.warn(err);
    }
    if (!prayer?.text) {
      textEl.textContent = 'Core repentance prayer is not available in this language yet.';
      return;
    }
    if (noteEl && prayer.instruction) noteEl.textContent = prayer.instruction;
    textEl.textContent = prayer.text;
  }

  window.addEventListener('lwm:language-changed', () => {
    fillCoreRepentance();
  });

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', () => {
      fillCoreRepentance();
    });
  } else {
    fillCoreRepentance();
  }
})();
