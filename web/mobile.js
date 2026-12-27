(function () {
  'use strict';
  if (!window.__IS_MOBILE_WEB__) return;

  var EMAIL = 'hammadramzan2068@gmail.com';
  var WA_NUM = '923160382068';
  var GITHUB = 'https://github.com/Hammadmughal123';

  var QALB_SCREENS = [
    { src: 'assets/assets/imgs/qalb_home.jpg', label: 'Quran & Home' },
    { src: 'assets/assets/imgs/qalb_hadith.jpg', label: 'Hadith Books' },
    { src: 'assets/assets/imgs/qalb_duas.jpg', label: 'Daily Duas' }
  ];

  var PROJECTS = {
    qalb: {
      title: 'Qalb-e-Huda',
      category: 'Latest Flagship App',
      tagline: 'Heart of Guidance · Offline-First Quran, Hadith & Masnoon Duas Companion',
      img: 'assets/assets/imgs/qalb_home.jpg',
      isPhone: true,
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
    var topbar = document.getElementById('m-topbar');
    var drawer = document.getElementById('m-drawer');
    var backdrop = document.getElementById('m-drawer-backdrop');
    var menuBtn = document.getElementById('m-menu-btn');
    var closeBtn = document.getElementById('m-drawer-close');
    var drawerLinks = document.querySelectorAll('.m-drawer-link');

    function openDrawer() {
      if (!drawer || !backdrop) return;
      drawer.classList.add('open');
      backdrop.classList.add('open');
      drawer.setAttribute('aria-hidden', 'false');
    }

    function closeDrawer() {
      if (!drawer || !backdrop) return;
      drawer.classList.remove('open');
      backdrop.classList.remove('open');
      drawer.setAttribute('aria-hidden', 'true');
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

    // Passive scroll listener for topbar elevation + active drawer highlight
    var sections = Array.prototype.slice.call(document.querySelectorAll('section[data-nav]'));
    var scrollTick = false;
    window.addEventListener('scroll', function () {
      if (scrollTick) return;
      scrollTick = true;
      window.requestAnimationFrame(function () {
        scrollTick = false;
        var y = window.scrollY || window.pageYOffset || 0;
        if (topbar) {
          if (y > 24) topbar.classList.add('scrolled');
          else topbar.classList.remove('scrolled');
        }
        var current = 'home';
        for (var i = 0; i < sections.length; i++) {
          var rect = sections[i].getBoundingClientRect();
          if (rect.top <= 140) current = sections[i].getAttribute('data-nav');
        }
        drawerLinks.forEach(function (l) {
          l.classList.toggle('active', l.getAttribute('data-target') === current);
        });
      });
    }, { passive: true });

    // 1-tap Copy Email buttons
    document.querySelectorAll('[data-copy-email]').forEach(function (btn) {
      btn.addEventListener('click', function () {
        var origHtml = btn.innerHTML;
        function showCopied() {
          btn.classList.add('copied');
          btn.textContent = 'Copied!';
          setTimeout(function () {
            btn.classList.remove('copied');
            btn.innerHTML = origHtml;
          }, 1800);
        }
        if (navigator.clipboard && navigator.clipboard.writeText) {
          navigator.clipboard.writeText(EMAIL).then(showCopied).catch(showCopied);
        } else {
          var ta = document.createElement('textarea');
          ta.value = EMAIL;
          document.body.appendChild(ta);
          ta.select();
          try { document.execCommand('copy'); } catch (_) {}
          ta.remove();
          showCopied();
        }
      });
    });

    // Expertise filter pills
    var filterBtns = document.querySelectorAll('.m-filter-btn');
    var expCards = document.querySelectorAll('.m-exp-card');
    filterBtns.forEach(function (btn) {
      btn.addEventListener('click', function () {
        var cat = btn.getAttribute('data-filter');
        filterBtns.forEach(function (b) { b.classList.remove('active'); });
        btn.classList.add('active');
        expCards.forEach(function (card) {
          var cardCat = card.getAttribute('data-cat');
          card.classList.toggle('hidden', cat !== 'All' && cardCat !== cat);
        });
      });
    });

    // Qalb-e-Huda 3-screen interactive switcher
    var qalbImg = document.getElementById('m-qalb-img');
    var qalbTabs = document.querySelectorAll('.m-qalb-tab');
    qalbTabs.forEach(function (tab) {
      tab.addEventListener('click', function () {
        var idx = parseInt(tab.getAttribute('data-screen') || '0', 10);
        qalbTabs.forEach(function (t) { t.classList.remove('active'); });
        tab.classList.add('active');
        if (qalbImg && QALB_SCREENS[idx]) {
          qalbImg.src = QALB_SCREENS[idx].src;
          qalbImg.alt = 'Qalb-e-Huda ' + QALB_SCREENS[idx].label + ' screen';
        }
      });
    });

    // Project Bottom-Sheet Modal
    var modalBackdrop = document.getElementById('m-modal-backdrop');
    var modalContent = document.getElementById('m-modal-content');

    function closeModal() {
      if (!modalBackdrop) return;
      modalBackdrop.classList.remove('open');
      modalBackdrop.setAttribute('aria-hidden', 'true');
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
            '<h3 style="font-size:21px;font-weight:800;color:#fff;margin-bottom:4px;">' + p.title + '</h3>' +
            '<p style="font-size:12.5px;color:#34d399;font-weight:600;">' + p.tagline + '</p>' +
          '</div>' +
          '<button type="button" class="m-drawer-close" id="m-modal-close" aria-label="Close modal">&times;</button>' +
        '</div>' +
        '<img class="m-modal-img" src="' + p.img + '" alt="' + p.title + ' preview" />' +
        '<p style="font-size:13.5px;line-height:1.62;color:#d5e0ee;margin-bottom:14px;">' + p.description + '</p>' +
        groupsHtml +
        '<div class="m-chip-row" style="margin-bottom:16px;">' + chipsHtml + '</div>' +
        '<a class="m-btn-primary m-btn-full" href="' + p.github + '" target="_blank" rel="noopener">View on GitHub</a>';

      var mClose = document.getElementById('m-modal-close');
      if (mClose) mClose.addEventListener('click', closeModal);

      modalBackdrop.classList.add('open');
      modalBackdrop.setAttribute('aria-hidden', 'false');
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

    // Service card click -> select scope & scroll to Contact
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

    // Close modals/drawer on Escape
    document.addEventListener('keydown', function (e) {
      if (e.key === 'Escape') {
        closeDrawer();
        closeModal();
      }
    });

    // Dynamic year in footer
    var yrEl = document.getElementById('m-year');
    if (yrEl) yrEl.textContent = String(new Date().getFullYear());
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();
