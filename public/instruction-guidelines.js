(() => {
  const SEEN_KEY = 'lwm-instruction-guidelines-seen';

  function seen() {
    try {
      return localStorage.getItem(SEEN_KEY) === '1';
    } catch {
      return false;
    }
  }

  function markSeen() {
    try {
      localStorage.setItem(SEEN_KEY, '1');
    } catch {
      /* ignore */
    }
  }

  function isInstruction(el) {
    if (!el) return false;
    if (el.dataset && el.dataset.sitePage === 'prayer-videos') return true;
    const href = el.getAttribute('href') || '';
    return href.includes('site=core-prayers');
  }

  const overlay = document.createElement('div');
  overlay.className = 'instruction-guidelines-overlay';
  overlay.hidden = true;
  overlay.innerHTML =
    '<div class="instruction-guidelines-card" role="dialog" aria-modal="true" aria-labelledby="instruction-guidelines-text">' +
    '<button type="button" class="instruction-guidelines-close" aria-label="Close">×</button>' +
    '<p id="instruction-guidelines-text">Have you seen the <a href="guidelines.html">guidelines</a> yet?</p>' +
    '</div>';
  document.body.appendChild(overlay);

  const closeBtn = overlay.querySelector('.instruction-guidelines-close');
  const guidelinesLink = overlay.querySelector('a');
  let pending = null;

  function hide() {
    overlay.hidden = true;
  }

  function continueOn() {
    const target = pending;
    pending = null;
    markSeen();
    hide();
    if (!target) return;
    if (target.tagName === 'A') {
      location.href = target.href;
      return;
    }
    target.click();
  }

  closeBtn.addEventListener('click', continueOn);
  guidelinesLink.addEventListener('click', () => {
    markSeen();
  });

  document.addEventListener('click', (event) => {
    if (seen()) return;
    const control = event.target.closest('a, button');
    if (!isInstruction(control)) return;
    if (overlay.contains(control)) return;
    event.preventDefault();
    event.stopPropagation();
    pending = control;
    overlay.hidden = false;
  }, true);
})();
