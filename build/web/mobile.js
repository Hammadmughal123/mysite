(function () {
  'use strict';
  var initialized = false;

  var EMAIL = 'hammadramzan2068@gmail.com';
  var WA_NUM = '923160382068';
  var GITHUB = 'https://github.com/Hammadmughal123';

  var QALB_SCREENS = [
    { src: 'assets/assets/imgs/qalb_home.jpg', label: 'Quran & Home' },
    { src: 'assets/assets/imgs/qalb_hadith.jpg', label: 'Hadith' },
    { src: 'assets/assets/imgs/qalb_duas.jpg', label: 'Daily Duas' }
  ];

  var PROJECTS = {
    qalb: {
      title: 'Qalb-e-Huda',
      category: 'Latest Flagship App',
      tagline: 'Heart of Guidance · Offline-First Quran, Hadith & Masnoon Duas Companion',
      img: 'assets/assets/imgs/qalb_home.jpg',
      isPhone: true,
      gallery: QALB_SCREENS,
      description: 'Qalb-e-Huda (Heart of Guidance) is a calm, offline-first Islamic companion designed for daily Quran recitation, authentic Hadith study, and Masnoon Duas — crafted with zero clutter and soothing Light & Night Dark reading modes.',
      tech: ['Flutter', 'Offline-First DB', '6 Qaris Audio', 'Tafsir & Search', 'Firebase Auth'],
      groups: [
        {
          heading: 'HOLY QURAN — BOOK-STYLE MUSHAF & AUDIO',
          bullets: [
            'Read all 114 Surahs and 30 Juz (Paras) like a real Mushaf with smooth right-to-left page flipping and pinch-to-zoom.',
            'Tap any Ayah for Urdu & English translations, Tafsir Ibn Kathir (Urdu & English), instant verse copy, or bookmarks.',
            'Full-Surah and Ayah-by-Ayah recitations from 6 renowned Qaris (Alafasy, Abdul Basit, Maher Al Muaiqly, Al-Shuraim, Al-Husary, As-Sudais).',
            'Switch between IndoPak and Uthmani scripts with adjustable Arabic/Urdu font sizes and automatic Last Read resume.'
          ]
        },
        {
          heading: 'AUTHENTIC HADITH COLLECTIONS',
          bullets: [
            'Major authentic collections: Sahih al-Bukhari, Sahih Muslim, Sunan Abi Dawud, Jami at-Tirmidhi, Sunan an-Nasa\'i, Sunan Ibn Majah, and Muwatta Malik.',
            'One-time book download for fast offline reading in Arabic, Urdu, and English.',
            'Instant offline search by topic, keyword, or Hadith number, plus dedicated Hadith Bookmarks.'
          ]
        },
        {
          heading: 'DAILY DUAS, ADHKAR & PEACEFUL UX',
          bullets: [
            'Categorized authentic Duas for Morning & Evening, Prayer, Daily Routine, Travel, Forgiveness, and Healing & Protection.',
            'Arabic text with Urdu & English translations, references, 1-tap copy, and saved Dua Bookmarks.',
            'Light Mode and soothing Night Reading Dark Mode, fast global search, and core features usable freely without mandatory login.'
          ]
        }
      ],
      github: GITHUB
    },
    social: {
      title: 'Social Media Platform',
      category: 'Flutter App',
      tagline: 'Real-time feed, stories, instant chat & media sharing',
      img: 'assets/assets/imgs/02.jpg',
      stageClass: 'm-stage-white',
      description: 'A full-featured cross-platform social networking application built with Flutter and Firebase, delivering real-time feeds, rich media uploads, interactive notifications, and smooth gesture navigation.',
      tech: ['Flutter', 'Firebase', 'FCM', 'GetX'],
      groups: [{
        heading: 'KEY HIGHLIGHTS',
        bullets: [
          'Real-time Firestore feed & instant messaging',
          'Optimized image caching & smooth 60fps scrolling',
          'Push notifications via Firebase Cloud Messaging'
        ]
      }],
      github: GITHUB
    },
    crm: {
      title: 'Enterprise CRM System UI',
      category: 'UI/UX System',
      tagline: 'Analytics-driven pipeline & client operations interface',
      img: 'assets/assets/imgs/1.jpeg',
      stageClass: 'm-stage-soft',
      description: 'A sleek, high-clarity Customer Relationship Management design system and Flutter dashboard interface featuring deal pipelines, lead velocity analytics, and modular responsive components.',
      tech: ['Flutter', 'Figma', 'Responsive UI', 'Charts'],
      groups: [{
        heading: 'KEY HIGHLIGHTS',
        bullets: [
          'Modular component architecture & dark/light tokens',
          'Interactive KPI cards & real-time pipeline boards',
          'Adaptive layout across desktop, tablet, and mobile'
        ]
      }],
      github: GITHUB
    },
    fitness: {
      title: 'Smart Fitness & Workout App',
      category: 'Health & Fitness',
      tagline: 'Guided routines, timers, progress rings & workout tracking',
      img: 'assets/assets/imgs/03.jpg',
      stageClass: 'm-stage-white',
      description: 'A dynamic fitness companion app crafted in Flutter with custom workout intervals, animated progress telemetry, local persistence, and motivational daily streak reminders.',
      tech: ['Flutter', 'Dart', 'Local Storage', 'Animations'],
      groups: [{
        heading: 'KEY HIGHLIGHTS',
        bullets: [
          'Custom animated timers & calorie tracking',
          'Offline-first workout plans with local storage',
          'Personalized local push reminders & milestones'
        ]
      }],
      github: GITHUB
    },
    botanical: {
      title: 'Botanical Commerce App',
      category: 'E-Commerce',
      tagline: 'Editorial plant shopping with fluid hero transitions',
      img: 'assets/assets/imgs/04.jpg',
      stageClass: 'm-stage-white',
      description: 'A refined mobile storefront experience built in Flutter showcasing fluid hero animations, smart plant care cards, instant search filters, and an effortless cart & checkout flow.',
      tech: ['Flutter', 'Riverpod', 'Custom UI', 'Stripe'],
      groups: [{
        heading: 'KEY HIGHLIGHTS',
        bullets: [
          'Shared-element hero transitions & micro-interactions',
          'Clean cart state management & filterable catalog',
          'Stripe-ready checkout UX architecture'
        ]
      }],
      github: GITHUB
    }
  };

  function init() {
    if (initialized || !window.__IS_MOBILE_WEB__) return;
    initialized = true;
    var topbar = document.getElementById('m-topbar');
    var drawer = document.getElementById('m-drawer');
    var backdrop = document.getElementById('m-drawer-backdrop');
    var menuBtn = document.getElementById('m-menu-btn');
    var closeBtn = document.getElementById('m-drawer-close');
    var drawerLinks = document.querySelectorAll('.m-drawer-link');
    var toastEl = document.getElementById('m-toast');
    var toastTimer = null;

    function showToast(message) {
      if (!toastEl) return;
      toastEl.textContent = message;
      toastEl.classList.add('show');
      if (toastTimer) clearTimeout(toastTimer);
      toastTimer = setTimeout(function () {
        toastEl.classList.remove('show');
      }, 2000);
    }

    function openDrawer() {
      if (!drawer || !backdrop) return;
      drawer.classList.add('open');
      backdrop.classList.add('open');
      drawer.setAttribute('aria-hidden', 'false');
      if (menuBtn) menuBtn.setAttribute('aria-expanded', 'true');
      document.body.classList.add('m-lock-scroll');
    }

    function closeDrawer() {
      if (!drawer || !backdrop) return;
      drawer.classList.remove('open');
      backdrop.classList.remove('open');
      drawer.setAttribute('aria-hidden', 'true');
      if (menuBtn) menuBtn.setAttribute('aria-expanded', 'false');
      document.body.classList.remove('m-lock-scroll');
    }

    if (menuBtn) menuBtn.addEventListener('click', openDrawer);
    if (closeBtn) closeBtn.addEventListener('click', closeDrawer);
    if (backdrop) backdrop.addEventListener('click', closeDrawer);

    drawerLinks.forEach(function (link) {
      link.addEventListener('click', function () {
        drawerLinks.forEach(function (l) { l.classList.remove('active'); });
        link.classList.add('active');
        closeDrawer();
      });
    });

    // Symmetrical Bi-Directional 3D Spring Scroll Reveals (Zero dead-zone — Down & Back-Scroll Up)
    var reducedMotion = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    var revealEls = document.querySelectorAll('[data-mreveal]');
    if ('IntersectionObserver' in window && revealEls.length && !reducedMotion) {
      document.documentElement.classList.add('m-js-ready');
      var observer = new IntersectionObserver(function (entries) {
        entries.forEach(function (entry) {
          var el = entry.target;
          if (entry.isIntersecting) {
            el.classList.add('is-in');
          } else {
            var topBound = entry.rootBounds ? entry.rootBounds.top : 0;
            if (entry.boundingClientRect.bottom <= topBound + 36) {
              el.setAttribute('data-from', 'top');
            } else {
              el.removeAttribute('data-from');
            }
            el.classList.remove('is-in');
          }
        });
      }, { rootMargin: '-3% 0px -8% 0px', threshold: 0.01 });
      revealEls.forEach(function (el) { observer.observe(el); });
    }

    // Hero Telemetry Count-Up Numbers
    if (!reducedMotion) {
      document.querySelectorAll('[data-mcount]').forEach(function (el) {
        var endVal = parseInt(el.getAttribute('data-mcount') || '0', 10);
        var suffix = el.getAttribute('data-suffix') || '';
        var dur = 850;
        var startTs = null;
        function step(ts) {
          if (!startTs) startTs = ts;
          var t = Math.min(1, (ts - startTs) / dur);
          var eased = 1 - Math.pow(1 - t, 3);
          el.textContent = Math.max(1, Math.round(eased * endVal)) + suffix;
          if (t < 1) window.requestAnimationFrame(step);
        }
        window.requestAnimationFrame(step);
      });
    }

    // Zero-Reflow Cached Scroll Engine: progress bar + timeline beam + active drawer link
    var scrollBar = document.getElementById('m-scroll-bar');
    var timelineEl = document.getElementById('m-timeline');
    var tlFill = document.getElementById('m-tl-fill');
    var tlDots = timelineEl ? Array.prototype.slice.call(timelineEl.querySelectorAll('.m-tl-dot')) : [];
    var sections = Array.prototype.slice.call(document.querySelectorAll('section[data-nav]'));

    var mMetrics = {
      vh: window.innerHeight || 760,
      maxScroll: 1,
      sections: [],
      tlTop: 0,
      tlHeight: 1,
      tlDotsY: []
    };

    function getDocTop(el) {
      var t = 0;
      var c = el;
      while (c) {
        t += c.offsetTop || 0;
        c = c.offsetParent;
      }
      return t;
    }

    function measureMobileLayout() {
      if (!window.__IS_MOBILE_WEB__) return;
      mMetrics.vh = window.innerHeight || 760;
      mMetrics.maxScroll = Math.max(1, document.documentElement.scrollHeight - mMetrics.vh);
      mMetrics.sections = sections.map(function (s) {
        return { id: s.getAttribute('data-nav'), top: getDocTop(s) };
      });
      if (timelineEl) {
        mMetrics.tlTop = getDocTop(timelineEl);
        mMetrics.tlHeight = Math.max(1, timelineEl.offsetHeight);
        mMetrics.tlDotsY = tlDots.map(function (d) { return getDocTop(d); });
      }
    }

    var scrollTick = false;
    function paintMobileScroll() {
      scrollTick = false;
      if (!window.__IS_MOBILE_WEB__) return;
      var y = window.scrollY || window.pageYOffset || 0;
      var pct = Math.min(1, Math.max(0, y / mMetrics.maxScroll));

      if (scrollBar) scrollBar.style.transform = 'scaleX(' + pct.toFixed(4) + ')';
      if (topbar) topbar.classList.toggle('scrolled', y > 18);

      var current = 'home';
      var threshold = y + 150;
      for (var i = 0; i < mMetrics.sections.length; i++) {
        if (mMetrics.sections[i].top <= threshold) {
          current = mMetrics.sections[i].id;
        }
      }
      drawerLinks.forEach(function (l) {
        l.classList.toggle('active', l.getAttribute('data-target') === current);
      });

      if (!reducedMotion && tlFill) {
        var trigger = y + mMetrics.vh * 0.72;
        var fillPct = Math.min(1, Math.max(0, (trigger - mMetrics.tlTop) / mMetrics.tlHeight));
        tlFill.style.transform = 'scaleY(' + fillPct.toFixed(4) + ')';
        for (var d = 0; d < tlDots.length; d++) {
          tlDots[d].classList.toggle('is-lit', mMetrics.tlDotsY[d] <= trigger + 14);
        }
      }
    }

    window.addEventListener('scroll', function () {
      if (scrollTick) return;
      scrollTick = true;
      window.requestAnimationFrame(paintMobileScroll);
    }, { passive: true });

    var mResizeTimer = null;
    window.addEventListener('resize', function () {
      if (mResizeTimer) clearTimeout(mResizeTimer);
      mResizeTimer = setTimeout(function () {
        measureMobileLayout();
        paintMobileScroll();
      }, 120);
    }, { passive: true });

    measureMobileLayout();
    paintMobileScroll();
    if (document.fonts && document.fonts.ready) {
      document.fonts.ready.then(function () {
        measureMobileLayout();
        paintMobileScroll();
      });
    }
    window.addEventListener('load', function () {
      measureMobileLayout();
      paintMobileScroll();
    });

    // 1-tap Copy Email with toast feedback
    document.querySelectorAll('[data-copy-email]').forEach(function (btn) {
      btn.addEventListener('click', function () {
        var labelSpan = btn.querySelector('span');
        var origText = labelSpan ? labelSpan.textContent : btn.textContent;
        function onCopied() {
          btn.classList.add('copied');
          if (labelSpan) labelSpan.textContent = 'Copied';
          else btn.textContent = 'Copied';
          showToast('Email copied to clipboard');
          setTimeout(function () {
            btn.classList.remove('copied');
            if (labelSpan) labelSpan.textContent = origText;
            else btn.textContent = origText;
          }, 1800);
        }
        if (navigator.clipboard && navigator.clipboard.writeText) {
          navigator.clipboard.writeText(EMAIL).then(onCopied).catch(onCopied);
        } else {
          var ta = document.createElement('textarea');
          ta.value = EMAIL;
          ta.style.position = 'fixed';
          ta.style.opacity = '0';
          document.body.appendChild(ta);
          ta.select();
          try { document.execCommand('copy'); } catch (_) {}
          ta.remove();
          onCopied();
        }
      });
    });

    // Expertise segmented filter
    var filterBtns = document.querySelectorAll('.m-filter-btn');
    var expCards = document.querySelectorAll('.m-exp-card');
    filterBtns.forEach(function (btn) {
      btn.addEventListener('click', function () {
        var cat = btn.getAttribute('data-filter');
        filterBtns.forEach(function (b) { b.classList.remove('active'); });
        btn.classList.add('active');
        expCards.forEach(function (card) {
          var match = cat === 'All' || card.getAttribute('data-cat') === cat;
          card.classList.toggle('hidden', !match);
          if (match) card.classList.add('is-in');
        });
        measureMobileLayout();
        paintMobileScroll();
      });
    });

    // Qalb-e-Huda 3-screen switcher with subtle crossfade
    var qalbImg = document.getElementById('m-qalb-img');
    var qalbTabs = document.querySelectorAll('.m-qalb-tab');
    qalbTabs.forEach(function (tab) {
      tab.addEventListener('click', function () {
        var idx = parseInt(tab.getAttribute('data-screen') || '0', 10);
        qalbTabs.forEach(function (t) {
          t.classList.remove('active');
          t.setAttribute('aria-selected', 'false');
        });
        tab.classList.add('active');
        tab.setAttribute('aria-selected', 'true');
        if (qalbImg && QALB_SCREENS[idx]) {
          qalbImg.classList.add('is-swapping');
          setTimeout(function () {
            qalbImg.src = QALB_SCREENS[idx].src;
            qalbImg.alt = 'Qalb-e-Huda ' + QALB_SCREENS[idx].label + ' screen';
            qalbImg.classList.remove('is-swapping');
          }, 100);
        }
      });
    });

    // Project Detail Bottom Sheet
    var modalBackdrop = document.getElementById('m-modal-backdrop');
    var modalContent = document.getElementById('m-modal-content');

    function closeModal() {
      if (!modalBackdrop) return;
      modalBackdrop.classList.remove('open');
      modalBackdrop.setAttribute('aria-hidden', 'true');
      document.body.classList.remove('m-lock-scroll');
    }

    function openProjectModal(key) {
      var p = PROJECTS[key];
      if (!p || !modalBackdrop || !modalContent) return;

      var groupsHtml = (p.groups || []).map(function (g) {
        var bullets = g.bullets.map(function (b) { return '<li>' + b + '</li>'; }).join('');
        return '<div class="m-modal-group"><h4>' + g.heading + '</h4><ul>' + bullets + '</ul></div>';
      }).join('');

      var chipsHtml = (p.tech || []).map(function (t) {
        return '<span class="m-chip">' + t + '</span>';
      }).join('');

      modalContent.innerHTML =
        '<div class="m-modal-head">' +
          '<div>' +
            '<div class="m-proj-cat">' + p.category + '</div>' +
            '<h3 class="m-modal-title">' + p.title + '</h3>' +
            '<p class="m-modal-tag">' + p.tagline + '</p>' +
          '</div>' +
          '<button type="button" class="m-icon-close" id="m-modal-close" aria-label="Close project details">' +
            '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg>' +
          '</button>' +
        '</div>' +
        '<img class="m-modal-img" src="' + p.img + '" alt="' + p.title + ' preview" />' +
        '<p class="m-modal-desc">' + p.description + '</p>' +
        groupsHtml +
        '<div class="m-chip-row m-modal-tags">' + chipsHtml + '</div>' +
        '<a class="m-btn-primary m-btn-full" href="' + p.github + '" target="_blank" rel="noopener">View on GitHub</a>';

      var mClose = document.getElementById('m-modal-close');
      if (mClose) mClose.addEventListener('click', closeModal);

      modalBackdrop.classList.add('open');
      modalBackdrop.setAttribute('aria-hidden', 'false');
      document.body.classList.add('m-lock-scroll');
    }

    if (modalBackdrop) {
      modalBackdrop.addEventListener('click', function (e) {
        if (e.target === modalBackdrop) closeModal();
      });
    }

    document.querySelectorAll('[data-project]').forEach(function (el) {
      el.addEventListener('click', function () {
        openProjectModal(el.getAttribute('data-project'));
      });
    });

    // Service card tap -> select project scope & scroll to Contact
    var selectedScope = 'Flutter / Cross-Platform App (Android + iOS)';
    var scopeBtns = document.querySelectorAll('.m-scope-pill');
    function setScope(scopeVal) {
      selectedScope = scopeVal;
      scopeBtns.forEach(function (b) {
        b.classList.toggle('active', b.getAttribute('data-scope') === scopeVal);
      });
    }
    scopeBtns.forEach(function (b) {
      b.addEventListener('click', function () {
        setScope(b.getAttribute('data-scope'));
      });
    });

    document.querySelectorAll('[data-service-scope]').forEach(function (card) {
      card.addEventListener('click', function () {
        setScope(card.getAttribute('data-service-scope'));
        var target = document.getElementById('contact');
        if (target) target.scrollIntoView({ behavior: 'smooth' });
      });
    });

    // WhatsApp Project Brief Form
    var briefForm = document.getElementById('m-brief-form');
    if (briefForm) {
      briefForm.addEventListener('submit', function (e) {
        e.preventDefault();
        var nameInput = document.getElementById('m-name');
        var detailsInput = document.getElementById('m-details');
        var name = (nameInput && nameInput.value.trim()) ? nameInput.value.trim() : 'a client';
        var details = (detailsInput && detailsInput.value.trim()) ? detailsInput.value.trim() : '';
        var msg = "Hi Hammad! I'm " + name + ". I'd like to discuss a " + selectedScope + ' project.' +
          (details ? '\n\nDetails: ' + details : '');
        window.open('https://wa.me/' + WA_NUM + '?text=' + encodeURIComponent(msg), '_blank', 'noopener');
      });
    }

    // Close overlays on Escape
    document.addEventListener('keydown', function (e) {
      if (e.key === 'Escape') {
        closeDrawer();
        closeModal();
      }
    });

    // Dynamic footer year
    var yrEl = document.getElementById('m-year');
    if (yrEl) yrEl.textContent = String(new Date().getFullYear());
  }

  function bootOrDefer() {
    init();
    window.addEventListener('resize', function () {
      if (window.__SYNC_VIEWPORT_MODE__) window.__SYNC_VIEWPORT_MODE__();
      init();
    });
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', bootOrDefer);
  } else {
    bootOrDefer();
  }
})();
