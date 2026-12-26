/* Animal Crossing UI showcase — interactions */
(() => {
  'use strict';

  const $ = (selector, root = document) => root.querySelector(selector);
  const $$ = (selector, root = document) => [...root.querySelectorAll(selector)];

  /* ------------------------------------------------------------------------
     Theme playground (real palette values from ACUIThemePresets)
     ------------------------------------------------------------------------ */

  const PRESETS = [
    {
      id: 'island',
      name: 'Island',
      tagline: 'Reference palette',
      light: { bg: '#F8F8F0', surface: '#F7F3DF', text: '#794F27', muted: '#8A7B66', primary: '#19C8B9', secondary: '#FFCC00', border: '#C4B89E' },
      dark: { bg: '#211C15', surface: '#322B20', text: '#F5EDDC', muted: '#B7A88E', primary: '#3DD4C6', secondary: '#FFCC00', border: '#5A4F3D' },
    },
    {
      id: 'isabelle',
      name: 'Isabelle',
      tagline: 'Cheerful yellow',
      light: { bg: '#FFFDF5', surface: '#FFF9E6', text: '#3E2723', muted: '#6D4C41', primary: '#F4D03F', secondary: '#FF9A76', border: '#E0D5B7' },
      dark: { bg: '#2C2416', surface: '#3D3424', text: '#FFF8DC', muted: '#D4C5A0', primary: '#F4D03F', secondary: '#FF9A76', border: '#5A4E32' },
    },
    {
      id: 'tomNook',
      name: 'Tom Nook',
      tagline: 'Leafy green',
      light: { bg: '#F8F6F0', surface: '#EDEBE0', text: '#2C3E2C', muted: '#556B55', primary: '#6B8E23', secondary: '#8B4513', border: '#C4D5B5' },
      dark: { bg: '#1A2F1A', surface: '#2A3F2A', text: '#F0E6D2', muted: '#C4B5A0', primary: '#6B8E23', secondary: '#8B4513', border: '#3E5A3E' },
    },
    {
      id: 'kkSlider',
      name: 'K.K. Slider',
      tagline: 'Easy-going blue',
      light: { bg: '#F5F8FA', surface: '#FFFFFF', text: '#2C3E50', muted: '#5A6C7D', primary: '#4A90E2', secondary: '#FFFFFF', border: '#BDC3C7' },
      dark: { bg: '#1A1F2E', surface: '#2A2F3E', text: '#F0F4F8', muted: '#C5D0DC', primary: '#4A90E2', secondary: '#E8E8E8', border: '#3E4A5E' },
    },
    {
      id: 'celeste',
      name: 'Celeste',
      tagline: 'Starry pink',
      light: { bg: '#FFF5F8', surface: '#FFF0F5', text: '#3E1F2C', muted: '#6D4C5A', primary: '#E91E63', secondary: '#9C27B0', border: '#E8B8D0' },
      dark: { bg: '#1A0F1F', surface: '#2A1F2F', text: '#FFF0F5', muted: '#E6C5D0', primary: '#E91E63', secondary: '#9C27B0', border: '#4E3A5E' },
    },
    {
      id: 'blathers',
      name: 'Blathers',
      tagline: 'Museum brown',
      light: { bg: '#FAF7F0', surface: '#F5E6D3', text: '#2C2416', muted: '#5A4A32', primary: '#5F4B32', secondary: '#008B8B', border: '#D4C5B0' },
      dark: { bg: '#1A1410', surface: '#2A2420', text: '#F5E6D3', muted: '#D4C5B0', primary: '#5F4B32', secondary: '#008B8B', border: '#4A3A28' },
    },
    {
      id: 'timmyTommy',
      name: 'Timmy & Tommy',
      tagline: 'Energetic orange',
      light: { bg: '#FFFAF5', surface: '#FFF5E6', text: '#3E2A1C', muted: '#6D5A4C', primary: '#FF8C42', secondary: '#4A9EE0', border: '#FFD5B8' },
      dark: { bg: '#1F1A14', surface: '#2F2A24', text: '#FFF8F0', muted: '#E6D5C0', primary: '#FF8C42', secondary: '#4A9EE0', border: '#5A4E42' },
    },
    {
      id: 'spring',
      name: 'Spring',
      tagline: 'Cherry blossom',
      light: { bg: '#FFFAFC', surface: '#FFF5F7', text: '#3E2A2E', muted: '#6D5A5E', primary: '#FFB7C5', secondary: '#9ACD7B', border: '#FFD5E0' },
      dark: { bg: '#1F1A1F', surface: '#2F2A2F', text: '#FFF5F8', muted: '#E6D0D5', primary: '#FFB7C5', secondary: '#9ACD7B', border: '#5A4A5A' },
    },
    {
      id: 'summer',
      name: 'Summer',
      tagline: 'Tropical turquoise',
      light: { bg: '#F5FFFF', surface: '#E0F7FA', text: '#1A3E3E', muted: '#4A6D6D', primary: '#00CED1', secondary: '#FFC107', border: '#B0E5E8' },
      dark: { bg: '#0F1F1F', surface: '#1F2F2F', text: '#F0FFFF', muted: '#C0E0E0', primary: '#00CED1', secondary: '#FFC107', border: '#3A5A5A' },
    },
    {
      id: 'autumn',
      name: 'Autumn',
      tagline: 'Warm harvest',
      light: { bg: '#FFFAF0', surface: '#FFF5E6', text: '#3E2A16', muted: '#6D5A46', primary: '#D2691E', secondary: '#FF8C00', border: '#FFD5A8' },
      dark: { bg: '#1F1610', surface: '#2F2620', text: '#FFF5E6', muted: '#E6D5C0', primary: '#D2691E', secondary: '#FF8C00', border: '#5A4632' },
    },
    {
      id: 'winter',
      name: 'Winter',
      tagline: 'Snowy blue',
      light: { bg: '#F8FCFF', surface: '#FFFFFF', text: '#1A2E3E', muted: '#4A5E6D', primary: '#5F9EA0', secondary: '#FFFFFF', border: '#B0C8D8' },
      dark: { bg: '#0F1A1F', surface: '#1F2A2F', text: '#F0F8FF', muted: '#C0D8E0', primary: '#5F9EA0', secondary: '#E0F2F1', border: '#3A4A5A' },
    },
    {
      id: 'pastel',
      name: 'Pastel',
      tagline: 'Soft lavender',
      light: { bg: '#FFFAFF', surface: '#FFF5FF', text: '#3E2A4E', muted: '#6D5A7D', primary: '#B39DDB', secondary: '#90CAF9', border: '#E8D5F0' },
      dark: { bg: '#1A1520', surface: '#2A2530', text: '#FFF5FF', muted: '#E0D5E6', primary: '#B39DDB', secondary: '#90CAF9', border: '#4A3A5A' },
    },
    {
      id: 'vibrant',
      name: 'Vibrant',
      tagline: 'High energy',
      light: { bg: '#FFFAFC', surface: '#FFF5F7', text: '#1A0A0F', muted: '#4A2A3A', primary: '#FF1744', secondary: '#00E676', border: '#FFB0C8' },
      dark: { bg: '#1A0A0F', surface: '#2A1A1F', text: '#FFFFFF', muted: '#E0C0D0', primary: '#FF1744', secondary: '#00E676', border: '#5A3A4A' },
    },
    {
      id: 'highContrast',
      name: 'High contrast',
      tagline: 'Maximum readability',
      light: { bg: '#FFFFFF', surface: '#F5F5F5', text: '#000000', muted: '#333333', primary: '#0000FF', secondary: '#FF00FF', border: '#000000' },
      dark: { bg: '#000000', surface: '#1A1A1A', text: '#FFFFFF', muted: '#E0E0E0', primary: '#FFFF00', secondary: '#00FFFF', border: '#FFFFFF' },
    },
  ];

  const preview = $('#theme-preview');
  const presetGrid = $('#preset-grid');
  const themeCode = $('#theme-code');
  const themeCodeCopy = $('#theme-code-copy');
  let activePreset = PRESETS[0];
  let activeMode = 'light';

  const parseHex = (hex) => {
    const clean = hex.replace('#', '');
    const full = clean.length === 3 ? clean.split('').map((c) => c + c).join('') : clean;
    return [parseInt(full.slice(0, 2), 16), parseInt(full.slice(2, 4), 16), parseInt(full.slice(4, 6), 16)];
  };

  const toHex = (rgb) => `#${rgb.map((v) => Math.max(0, Math.min(255, Math.round(v))).toString(16).padStart(2, '0')).join('')}`;

  const mix = (hexA, hexB, amountA) => {
    const a = parseHex(hexA);
    const b = parseHex(hexB);
    return toHex(a.map((v, i) => v * amountA + b[i] * (1 - amountA)));
  };

  const luminance = (hex) => {
    const [r, g, b] = parseHex(hex).map((v) => {
      const c = v / 255;
      return c <= 0.04045 ? c / 12.92 : Math.pow((c + 0.055) / 1.055, 2.4);
    });
    return 0.2126 * r + 0.7152 * g + 0.0722 * b;
  };

  const inkOn = (hex) => (luminance(hex) > 0.36 ? '#2A1A0C' : '#FFFFFF');

  const renderPresetButtons = () => {
    if (!presetGrid) return;
    PRESETS.forEach((preset) => {
      const button = document.createElement('button');
      button.type = 'button';
      button.className = 'preset-btn';
      button.dataset.preset = preset.id;
      button.setAttribute('aria-pressed', preset.id === activePreset.id ? 'true' : 'false');
      button.innerHTML = `<i class="preset-swatch" style="--sw:${preset.light.primary}"></i><span class="preset-name">${preset.name}</span>`;
      presetGrid.appendChild(button);
    });
  };

  const applyTheme = () => {
    if (!preview) return;
    const colors = activePreset[activeMode];
    const style = preview.style;

    style.setProperty('--p-bg', colors.bg);
    style.setProperty('--p-surface', colors.surface);
    style.setProperty('--p-text', colors.text);
    style.setProperty('--p-muted', colors.muted);
    style.setProperty('--p-primary', colors.primary);
    style.setProperty('--p-secondary', colors.secondary);
    style.setProperty('--p-border', colors.border);
    style.setProperty('--p-on-primary', inkOn(colors.primary));
    style.setProperty('--p-primary-soft', mix(colors.primary, colors.surface, 0.16));
    style.setProperty('--p-secondary-soft', mix(colors.secondary, colors.surface, 0.2));
    style.setProperty('--p-primary-shadow', mix(colors.primary, '#000000', 0.68));

    const pill = $('#theme-pill');
    const subtitle = $('#theme-subtitle');
    if (pill) pill.textContent = activePreset.name;
    if (subtitle) subtitle.textContent = `${activePreset.tagline} · ${activeMode}`;

    const snippet = `ACUIThemePresets.${activePreset.id}(dark: ${activeMode === 'dark'})`;
    if (themeCode) themeCode.textContent = snippet;
    if (themeCodeCopy) {
      themeCodeCopy.dataset.copy = snippet;
      themeCodeCopy.classList.remove('is-copied');
    }

    $$('.preset-btn', presetGrid).forEach((button) => {
      const selected = button.dataset.preset === activePreset.id;
      button.classList.toggle('is-active', selected);
      button.setAttribute('aria-pressed', selected ? 'true' : 'false');
      const preset = PRESETS.find((item) => item.id === button.dataset.preset);
      const swatch = $('.preset-swatch', button);
      if (preset && swatch) swatch.style.setProperty('--sw', preset[activeMode].primary);
    });

    $$('[data-brightness]').forEach((button) => {
      const selected = button.dataset.brightness === activeMode;
      button.classList.toggle('is-active', selected);
      button.setAttribute('aria-pressed', selected ? 'true' : 'false');
    });

    const swatches = [
      ['Primary', colors.primary],
      ['Secondary', colors.secondary],
      ['Background', colors.bg],
      ['Surface', colors.surface],
      ['Ink', colors.text],
    ];
    const swatchRoot = $('#theme-swatches');
    if (swatchRoot) {
      swatchRoot.innerHTML = swatches
        .map(([label, color]) => `<span class="swatch"><i style="--sw:${color}"></i>${label}</span>`)
        .join('');
    }
  };

  const setupThemePlayground = () => {
    if (!preview) return;
    renderPresetButtons();
    if (presetGrid) {
      presetGrid.addEventListener('click', (event) => {
        const button = event.target.closest('[data-preset]');
        if (!button) return;
        const found = PRESETS.find((item) => item.id === button.dataset.preset);
        if (!found) return;
        activePreset = found;
        applyTheme();
      });
    }
    $$('[data-brightness]').forEach((button) => {
      button.addEventListener('click', () => {
        activeMode = button.dataset.brightness === 'dark' ? 'dark' : 'light';
        applyTheme();
      });
    });
    applyTheme();
  };

  /* ------------------------------------------------------------------------
     Clipboard + toast
     ------------------------------------------------------------------------ */

  const toast = $('#toast');
  let toastTimer;
  const showToast = (message) => {
    if (!toast) return;
    toast.textContent = message;
    toast.classList.add('is-visible');
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => toast.classList.remove('is-visible'), 1800);
  };

  const copyText = async (text) => {
    if (navigator.clipboard && window.isSecureContext) {
      await navigator.clipboard.writeText(text);
      return;
    }
    const textarea = document.createElement('textarea');
    textarea.value = text;
    textarea.setAttribute('readonly', '');
    textarea.style.position = 'fixed';
    textarea.style.opacity = '0';
    document.body.appendChild(textarea);
    textarea.select();
    document.execCommand('copy');
    textarea.remove();
  };

  const setupCopyButtons = () => {
    document.addEventListener('click', async (event) => {
      const button = event.target.closest('[data-copy]');
      if (!button) return;
      event.preventDefault();
      try {
        await copyText(button.dataset.copy || '');
        showToast('Copied to clipboard');
        button.classList.add('is-copied');
        const icon = $('svg use', button);
        if (icon) icon.setAttribute('href', '#i-check');
        setTimeout(() => {
          button.classList.remove('is-copied');
          if (icon) icon.setAttribute('href', '#i-copy');
        }, 1700);
      } catch {
        showToast('Could not copy — select the text manually');
      }
    });
  };

  /* ------------------------------------------------------------------------
     Gallery filters + light/dark theme screenshot toggle
     ------------------------------------------------------------------------ */

  const setupGallery = () => {
    const filterButtons = $$('.filter-pill');
    const cards = $$('.shot-card');
    filterButtons.forEach((button) => {
      button.addEventListener('click', () => {
        const category = button.dataset.filter;
        filterButtons.forEach((item) => {
          const selected = item === button;
          item.classList.toggle('is-active', selected);
          item.setAttribute('aria-pressed', selected ? 'true' : 'false');
        });
        cards.forEach((card) => {
          const visible = category === 'all' || card.dataset.category === category;
          card.hidden = !visible;
          if (visible) card.classList.add('in-view');
        });
      });
    });

    const themeImg = $('#theme-shot-img');
    const themeCard = themeImg?.closest('.shot-card');
    const themeOpen = themeCard ? $('.shot-open', themeCard) : null;
    const updateThemeShot = (mode) => {
      if (!themeImg) return;
      const dark = mode === 'dark';
      themeImg.src = dark ? './assets/shots/themes-dark.webp' : './assets/shots/themes-light.webp';
      themeImg.alt = `Theme gallery page of the Animal Crossing UI example app in ${dark ? 'dark' : 'light'} mode`;
      $$('[data-theme-shot]').forEach((button) => {
        const active = button.dataset.themeShot === mode;
        button.classList.toggle('is-active', active);
        button.setAttribute('aria-pressed', active ? 'true' : 'false');
      });
      if (themeOpen) {
        themeOpen.dataset.full = themeImg.getAttribute('src');
        themeOpen.dataset.title = `Theme gallery — ${mode} mode`;
        themeOpen.dataset.desc = 'Character, seasonal and utility palettes in the example app.';
      }
    };
    $$('[data-theme-shot]').forEach((button) => {
      button.addEventListener('click', () => updateThemeShot(button.dataset.themeShot));
    });
    updateThemeShot('light');
  };

  /* ------------------------------------------------------------------------
     Lightbox
     ------------------------------------------------------------------------ */

  const setupLightbox = () => {
    const dialog = $('#lightbox');
    const image = $('#lightbox-img');
    const title = $('#lightbox-title');
    const desc = $('#lightbox-desc');
    if (!dialog || !image) return;

    let items = [];
    let index = 0;

    const collectItems = () => {
      items = $$('.shot-card')
        .filter((card) => !card.hidden)
        .map((card) => {
          const cardImage = $('.shot-media img', card);
          const opener = $('.shot-open', card);
          return {
            src: cardImage?.getAttribute('src') || opener?.dataset.full || '',
            alt: cardImage?.alt || '',
            title: opener?.dataset.title || 'Screenshot',
            desc: opener?.dataset.desc || '',
          };
        });
    };

    const render = () => {
      const item = items[index];
      if (!item) return;
      image.src = item.src;
      image.alt = item.alt;
      if (title) title.textContent = item.title;
      if (desc) desc.textContent = item.desc;
      const hasMultiple = items.length > 1;
      $('#lightbox-prev').hidden = !hasMultiple;
      $('#lightbox-next').hidden = !hasMultiple;
    };

    const openFromCard = (card) => {
      collectItems();
      const visibleCards = $$('.shot-card').filter((item) => !item.hidden);
      const cardIndex = visibleCards.indexOf(card);
      if (cardIndex < 0) return;
      index = cardIndex;
      render();
      if (typeof dialog.showModal === 'function') dialog.showModal();
      else dialog.setAttribute('open', '');
    };

    document.addEventListener('click', (event) => {
      const opener = event.target.closest('.shot-open');
      if (!opener) return;
      const card = opener.closest('.shot-card');
      if (card) openFromCard(card);
    });

    const close = () => {
      if (typeof dialog.close === 'function') dialog.close();
      else dialog.removeAttribute('open');
    };
    const step = (delta) => {
      if (!items.length) return;
      index = (index + delta + items.length) % items.length;
      render();
    };

    $('#lightbox-close')?.addEventListener('click', close);
    $('#lightbox-prev')?.addEventListener('click', () => step(-1));
    $('#lightbox-next')?.addEventListener('click', () => step(1));
    dialog.addEventListener('click', (event) => {
      if (event.target === dialog) close();
    });
    dialog.addEventListener('keydown', (event) => {
      if (event.key === 'ArrowLeft') { event.preventDefault(); step(-1); }
      if (event.key === 'ArrowRight') { event.preventDefault(); step(1); }
    });
  };

  /* ------------------------------------------------------------------------
     Code tabs + copy snippet
     ------------------------------------------------------------------------ */

  const setupCodeTabs = () => {
    const tabs = $$('[data-code-tab]');
    if (!tabs.length) return;
    const panels = $$('[data-code-panel]');
    const copyButton = $('#copy-code-button');

    const activate = (name) => {
      tabs.forEach((tab) => {
        const selected = tab.dataset.codeTab === name;
        tab.classList.toggle('is-active', selected);
        tab.setAttribute('aria-selected', selected ? 'true' : 'false');
        tab.tabIndex = selected ? 0 : -1;
      });
      panels.forEach((panel) => {
        const selected = panel.dataset.codePanel === name;
        panel.hidden = !selected;
        panel.classList.toggle('is-active', selected);
      });
    };

    tabs.forEach((tab, i) => {
      tab.addEventListener('click', () => activate(tab.dataset.codeTab));
      tab.addEventListener('keydown', (event) => {
        if (event.key !== 'ArrowRight' && event.key !== 'ArrowLeft') return;
        event.preventDefault();
        const next = tabs[(i + (event.key === 'ArrowRight' ? 1 : -1) + tabs.length) % tabs.length];
        activate(next.dataset.codeTab);
        next.focus();
      });
    });

    copyButton?.addEventListener('click', async () => {
      const activePanel = panels.find((panel) => !panel.hidden) || panels[0];
      if (!activePanel) return;
      try {
        await copyText(activePanel.textContent.trim());
        showToast('Code copied to clipboard');
        const label = $('span', copyButton);
        if (label) label.textContent = 'Copied';
        copyButton.classList.add('is-copied');
        setTimeout(() => {
          if (label) label.textContent = 'Copy';
          copyButton.classList.remove('is-copied');
        }, 1700);
      } catch {
        showToast('Could not copy — select the code manually');
      }
    });
  };

  /* ------------------------------------------------------------------------
     Header, mobile nav, reveal animations
     ------------------------------------------------------------------------ */

  const setupHeader = () => {
    const header = $('#site-header');
    const toggle = $('#menu-toggle');
    const nav = $('#site-nav');

    const onScroll = () => header?.classList.toggle('is-scrolled', window.scrollY > 12);
    onScroll();
    window.addEventListener('scroll', onScroll, { passive: true });

    const setMenu = (open) => {
      document.body.classList.toggle('nav-open', open);
      toggle?.setAttribute('aria-expanded', open ? 'true' : 'false');
      toggle?.setAttribute('aria-label', open ? 'Close menu' : 'Open menu');
    };

    toggle?.addEventListener('click', () => {
      setMenu(!document.body.classList.contains('nav-open'));
    });
    nav?.addEventListener('click', (event) => {
      if (event.target.closest('a')) setMenu(false);
    });
    document.addEventListener('click', (event) => {
      if (!document.body.classList.contains('nav-open')) return;
      if (header && !header.contains(event.target)) setMenu(false);
    });
    document.addEventListener('keydown', (event) => {
      if (event.key === 'Escape') setMenu(false);
    });
    window.addEventListener('resize', () => {
      if (window.innerWidth > 960) setMenu(false);
    });
  };

  const setupReveal = () => {
    const elements = $$('.reveal');
    const reduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    if (!('IntersectionObserver' in window) || reduced) {
      elements.forEach((element) => element.classList.add('in-view'));
      return;
    }
    const observer = new IntersectionObserver(
      (entries) => {
        entries.forEach((entry) => {
          if (!entry.isIntersecting) return;
          entry.target.classList.add('in-view');
          observer.unobserve(entry.target);
        });
      },
      { threshold: 0.01, rootMargin: '90px 0px 90px 0px' }
    );
    elements.forEach((element) => observer.observe(element));
  };

  /* ------------------------------------------------------------------------
     Boot
     ------------------------------------------------------------------------ */

  const boot = () => {
    setupThemePlayground();
    setupCopyButtons();
    setupGallery();
    setupLightbox();
    setupCodeTabs();
    setupHeader();
    setupReveal();
  };

  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', boot);
  else boot();
})();
