(function () {
  'use strict';

  var initialized = false;
  var EMAIL = 'hammadramzan2068@gmail.com';
  var WA_NUM = '923160382068';
  var GITHUB = 'https://github.com/Hammadmughal123';

  var ROLES = [
    'Mobile Systems Architect',
    'Flutter & Dart Specialist',
    'Native iOS Engineer (Swift)',
    'Native Android Engineer (Kotlin · Java)',
    'Firebase & Cloud Integrator'
  ];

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
      stageClass: 'white',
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
      stageClass: 'soft',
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
      stageClass: 'white',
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
      stageClass: 'white',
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

  function initDesktop() {
    if (initialized || window.__IS_MOBILE_WEB__) return;
    initialized = true;

    var root = document.getElementById('desktop-site');
    if (!root) return;

    var navWrap = document.getElementById('d-nav-wrap');
    var scrollBar = document.getElementById('d-scroll-bar');
    var navLinks = root.querySelectorAll('.d-nav-link');
    var sections = Array.prototype.slice.call(root.querySelectorAll('section[data-dnav]'));
    var toastEl = document.getElementById('d-toast');
    var toastTimer = null;

    function showToast(msg) {
      if (!toastEl) return;
      toastEl.textContent = msg;
      toastEl.classList.add('show');
      if (toastTimer) clearTimeout(toastTimer);
      toastTimer = setTimeout(function () {
        toastEl.classList.remove('show');
      }, 2000);
    }

    var reducedMotion = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;

    // 1. Symmetrical Bi-Directional 3D Spring Reveals (Zero dead-zone — plays identically scrolling DOWN & BACK UP!)
    var revealNodes = root.querySelectorAll('[data-reveal]:not([data-reveal-once])');
    if ('IntersectionObserver' in window && revealNodes.length && !reducedMotion) {
      document.documentElement.classList.add('d-anim-ready');
      var revealObserver = new IntersectionObserver(function (entries) {
        entries.forEach(function (entry) {
          var el = entry.target;
          if (entry.isIntersecting) {
            el.classList.add('is-in');
          } else {
            var topBound = entry.rootBounds ? entry.rootBounds.top : 0;
            if (entry.boundingClientRect.bottom <= topBound + 40) {
              // Exited off TOP of viewport -> on BACK-SCROLL UP enters from top
              el.setAttribute('data-from', 'top');
            } else {
              // Exited off BOTTOM of viewport -> on SCROLL DOWN enters from bottom (zero dead-zone!)
              el.removeAttribute('data-from');
            }
            el.classList.remove('is-in');
          }
        });
      }, { rootMargin: '-4% 0px -10% 0px', threshold: 0.01 });

      revealNodes.forEach(function (el) {
        revealObserver.observe(el);
      });
    }

    // 2. Zero-Reflow 120Hz Scroll Engine (ALL layout metrics cached — 0 getBoundingClientRect in scroll!)
    var spacePhoto = document.getElementById('d-space-photo');
    var navIndicator = document.getElementById('d-nav-indicator');
    var timelineEl = document.getElementById('d-timeline');
    var tlFill = document.getElementById('d-tl-fill');
    var tlNodes = timelineEl ? Array.prototype.slice.call(timelineEl.querySelectorAll('.d-tl-node')) : [];
    var parallaxEls = Array.prototype.slice.call(root.querySelectorAll('[data-parallax]'));
    var parallaxImgs = Array.prototype.slice.call(root.querySelectorAll('[data-parallax-img]'));

    // Cached layout geometry (recomputed ONLY on load, resize, or expertise filter change!)
    var metrics = {
      vh: window.innerHeight || 800,
      maxScroll: 1,
      sections: [],
      tlTop: 0,
      tlHeight: 1,
      tlNodesY: [],
      parallax: [],
      parallaxImgs: []
    };

    function getDocTop(el) {
      var top = 0;
      var cur = el;
      while (cur) {
        top += cur.offsetTop || 0;
        cur = cur.offsetParent;
      }
      return top;
    }

    function moveNavIndicator(activeLink) {
      if (!navIndicator || !activeLink) return;
      navIndicator.style.width = activeLink.offsetWidth + 'px';
      navIndicator.style.transform = 'translate3d(' + activeLink.offsetLeft + 'px, 0, 0)';
      navIndicator.style.opacity = '1';
    }

    function measureLayout() {
      if (window.__IS_MOBILE_WEB__) return;
      metrics.vh = window.innerHeight || 800;
      metrics.maxScroll = Math.max(1, document.documentElement.scrollHeight - metrics.vh);
      metrics.sections = sections.map(function (s) {
        return { id: s.getAttribute('data-dnav'), top: getDocTop(s) };
      });
      if (timelineEl) {
        metrics.tlTop = getDocTop(timelineEl);
        metrics.tlHeight = Math.max(1, timelineEl.offsetHeight);
        metrics.tlNodesY = tlNodes.map(function (n) { return getDocTop(n); });
      }
      metrics.parallax = parallaxEls.map(function (el) {
        return {
          el: el,
          top: getDocTop(el),
          height: el.offsetHeight || 200,
          speed: parseFloat(el.getAttribute('data-parallax') || '16')
        };
      });
      metrics.parallaxImgs = parallaxImgs.map(function (img) {
        var box = img.parentElement;
        return {
          el: img,
          top: getDocTop(box),
          height: box.offsetHeight || 200,
          speed: parseFloat(img.getAttribute('data-parallax-img') || '20')
        };
      });
      var currentLink = root.querySelector('.d-nav-link.active');
      if (currentLink) moveNavIndicator(currentLink);
    }

    var activeNavId = 'd-home';
    var scrollScheduled = false;

    function paintScrollFrame() {
      scrollScheduled = false;
      if (window.__IS_MOBILE_WEB__) return;

      var y = window.scrollY || window.pageYOffset || 0;
      var pct = Math.min(1, Math.max(0, y / metrics.maxScroll));

      // Top progress bar & navbar glass elevation
      if (scrollBar) scrollBar.style.transform = 'scaleX(' + pct.toFixed(4) + ')';
      if (navWrap) navWrap.classList.toggle('scrolled', y > 24);

      // Active nav link + smooth sliding glass indicator (pure cached arithmetic!)
      var current = 'd-home';
      var threshold = y + 200;
      for (var i = 0; i < metrics.sections.length; i++) {
        if (metrics.sections[i].top <= threshold) {
          current = metrics.sections[i].id;
        }
      }
      if (current !== activeNavId) {
        activeNavId = current;
        navLinks.forEach(function (link) {
          var isAct = link.getAttribute('data-dtarget') === current;
          link.classList.toggle('active', isAct);
          if (isAct) moveNavIndicator(link);
        });
      }

      if (reducedMotion) return;

      // A. Smooth GPU Space/Moon Backdrop Parallax (single composite op!)
      if (spacePhoto) {
        var bgShift = (-pct * 56).toFixed(2);
        spacePhoto.style.transform = 'translate3d(0, ' + bgShift + 'px, 0) scale(1.06)';
      }

      // B. Real-time Scroll-Scrubbed Experience Timeline Beam (draws down & retracts up!)
      if (tlFill) {
        var viewTrigger = y + metrics.vh * 0.72;
        var fillPct = Math.min(1, Math.max(0, (viewTrigger - metrics.tlTop) / metrics.tlHeight));
        tlFill.style.transform = 'scaleY(' + fillPct.toFixed(4) + ')';
        for (var n = 0; n < tlNodes.length; n++) {
          tlNodes[n].classList.toggle('is-lit', metrics.tlNodesY[n] <= viewTrigger + 16);
        }
      }

      // C. Zero-Reflow Continuous Parallax on Showcase Frames & Studio Photo
      var vh = metrics.vh;
      for (var p = 0; p < metrics.parallax.length; p++) {
        var item = metrics.parallax[p];
        var relTop = item.top - y;
        if (relTop + item.height > -120 && relTop < vh + 120) {
          var delta = ((relTop + item.height * 0.5) / vh) - 0.5;
          item.el.style.transform = 'translate3d(0, ' + (-delta * item.speed * 1.25).toFixed(2) + 'px, 0)';
        }
      }
      for (var q = 0; q < metrics.parallaxImgs.length; q++) {
        var im = metrics.parallaxImgs[q];
        var iTop = im.top - y;
        if (iTop + im.height > -120 && iTop < vh + 120) {
          var iDelta = ((iTop + im.height * 0.5) / vh) - 0.5;
          im.el.style.transform = 'scale(1.09) translate3d(0, ' + (-iDelta * im.speed).toFixed(2) + 'px, 0)';
        }
      }
    }

    function onScroll() {
      if (!scrollScheduled) {
        scrollScheduled = true;
        window.requestAnimationFrame(paintScrollFrame);
      }
    }

    window.addEventListener('scroll', onScroll, { passive: true });
    var resizeTimer = null;
    window.addEventListener('resize', function () {
      if (resizeTimer) clearTimeout(resizeTimer);
      resizeTimer = setTimeout(function () {
        measureLayout();
        paintScrollFrame();
      }, 120);
    }, { passive: true });

    // Initial measure after fonts/images layout settles
    measureLayout();
    paintScrollFrame();
    if (document.fonts && document.fonts.ready) {
      document.fonts.ready.then(function () {
        measureLayout();
        paintScrollFrame();
      });
    }
    window.addEventListener('load', function () {
      measureLayout();
      paintScrollFrame();
    });

    // 3. Tactile 3D Micro-Tilt + Border-Beam Specular Spotlight on Bento Cards
    root.querySelectorAll('.d-bento').forEach(function (card) {
      card.addEventListener('pointermove', function (e) {
        var rect = card.getBoundingClientRect();
        var x = e.clientX - rect.left;
        var y = e.clientY - rect.top;
        card.style.setProperty('--mx', x + 'px');
        card.style.setProperty('--my', y + 'px');
        if (!reducedMotion && (!card.hasAttribute('data-reveal') || card.classList.contains('is-in'))) {
          var nx = (x / Math.max(1, rect.width)) - 0.5;
          var ny = (y / Math.max(1, rect.height)) - 0.5;
          var rx = (-ny * 5.2).toFixed(2);
          var ry = (nx * 5.2).toFixed(2);
          card.style.transform = 'perspective(950px) translate3d(0, -4px, 0) rotateX(' + rx + 'deg) rotateY(' + ry + 'deg)';
        }
      }, { passive: true });

      card.addEventListener('pointerleave', function () {
        card.style.transform = '';
      });
    });

    // 3b. Subtle Magnetic Pull on Primary CTA Buttons
    if (!reducedMotion) {
      root.querySelectorAll('.d-btn-primary, .d-btn-emerald').forEach(function (btn) {
        btn.addEventListener('pointermove', function (e) {
          var rect = btn.getBoundingClientRect();
          var dx = ((e.clientX - rect.left) / rect.width - 0.5) * 8;
          var dy = ((e.clientY - rect.top) / rect.height - 0.5) * 6;
          btn.style.transform = 'translate3d(' + dx.toFixed(1) + 'px, ' + dy.toFixed(1) + 'px, 0)';
        }, { passive: true });
        btn.addEventListener('pointerleave', function () {
          btn.style.transform = '';
        });
      });
    }

    // 3c. Smooth Telemetry Count-Up Numbers in Hero
    if (!reducedMotion) {
      root.querySelectorAll('[data-count]').forEach(function (el) {
        var endVal = parseInt(el.getAttribute('data-count') || '0', 10);
        var suffix = el.getAttribute('data-suffix') || '';
        var dur = 900;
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

    // 4. Smooth Animated Role Switcher in Hero
    var roleEl = document.getElementById('d-role-text');
    var roleIdx = 0;
    if (roleEl) {
      setInterval(function () {
        if (window.__IS_MOBILE_WEB__) return;
        roleEl.classList.add('is-switching');
        setTimeout(function () {
          roleIdx = (roleIdx + 1) % ROLES.length;
          roleEl.textContent = ROLES[roleIdx];
          roleEl.classList.remove('is-switching');
        }, 210);
      }, 3400);
    }

    // 5. 1-Click Copy Email Buttons
    root.querySelectorAll('[data-dcopy-email]').forEach(function (btn) {
      btn.addEventListener('click', function () {
        var span = btn.querySelector('span');
        var orig = span ? span.textContent : btn.textContent;
        function done() {
          btn.classList.add('copied');
          if (span) span.textContent = 'Copied!';
          else btn.textContent = 'Copied!';
          showToast('Email copied to clipboard');
          setTimeout(function () {
            btn.classList.remove('copied');
            if (span) span.textContent = orig;
            else btn.textContent = orig;
          }, 1800);
        }
        if (navigator.clipboard && navigator.clipboard.writeText) {
          navigator.clipboard.writeText(EMAIL).then(done).catch(done);
        } else {
          var ta = document.createElement('textarea');
          ta.value = EMAIL;
          ta.style.position = 'fixed';
          ta.style.opacity = '0';
          document.body.appendChild(ta);
          ta.select();
          try { document.execCommand('copy'); } catch (_) {}
          ta.remove();
          done();
        }
      });
    });

    // 6. Expertise Filter Segmented Bar
    var filterBtns = root.querySelectorAll('.d-filter-btn');
    var expCards = root.querySelectorAll('.d-exp-card');
    filterBtns.forEach(function (btn) {
      btn.addEventListener('click', function () {
        var cat = btn.getAttribute('data-dfilter');
        filterBtns.forEach(function (b) { b.classList.remove('active'); });
        btn.classList.add('active');
        expCards.forEach(function (card) {
          var match = cat === 'All' || card.getAttribute('data-dcat') === cat;
          card.classList.toggle('is-hidden', !match);
          if (match) card.classList.add('is-in');
        });
        measureLayout();
        paintScrollFrame();
      });
    });

    // 7. Qalb-e-Huda Interactive 3-Phone Fan Showcase
    var fanItems = Array.prototype.slice.call(root.querySelectorAll('.d-fan-item'));
    var fanTabs = Array.prototype.slice.call(root.querySelectorAll('.d-fan-tab'));
    function setActivePhone(centerIdx) {
      var leftIdx = (centerIdx + 2) % 3;
      var rightIdx = (centerIdx + 1) % 3;
      fanItems.forEach(function (item, idx) {
        item.classList.remove('pos-left', 'pos-center', 'pos-right');
        if (idx === centerIdx) item.classList.add('pos-center');
        else if (idx === leftIdx) item.classList.add('pos-left');
        else if (idx === rightIdx) item.classList.add('pos-right');
      });
      fanTabs.forEach(function (t, idx) {
        t.classList.toggle('active', idx === centerIdx);
      });
    }
    fanTabs.forEach(function (tab) {
      tab.addEventListener('click', function () {
        setActivePhone(parseInt(tab.getAttribute('data-dfan') || '0', 10));
      });
    });
    fanItems.forEach(function (item) {
      item.addEventListener('click', function () {
        var idx = parseInt(item.getAttribute('data-dfan-item') || '0', 10);
        if (item.classList.contains('pos-center')) {
          openModal('qalb', idx);
        } else {
          setActivePhone(idx);
        }
      });
    });

    // 8. Horizontal Projects Carousel Arrows + Drag-to-Scroll
    var track = document.getElementById('d-proj-track');
    var prevBtn = document.getElementById('d-car-prev');
    var nextBtn = document.getElementById('d-car-next');
    if (track && prevBtn && nextBtn) {
      prevBtn.addEventListener('click', function () {
        track.scrollBy({ left: -346, behavior: 'smooth' });
      });
      nextBtn.addEventListener('click', function () {
        track.scrollBy({ left: 346, behavior: 'smooth' });
      });
    }

    // 9. Desktop Project Case-Study Modal
    var modalBackdrop = document.getElementById('d-modal-backdrop');
    var modalBody = document.getElementById('d-modal-body');

    function closeModal() {
      if (!modalBackdrop) return;
      modalBackdrop.classList.remove('open');
      modalBackdrop.setAttribute('aria-hidden', 'true');
      document.body.classList.remove('d-lock-scroll');
    }

    function openModal(key, initialIdx) {
      var p = PROJECTS[key];
      if (!p || !modalBackdrop || !modalBody) return;
      var activeIdx = initialIdx || 0;

      var mediaHtml = '';
      if (p.isPhone && p.gallery) {
        var tabs = p.gallery.map(function (g, i) {
          return '<button type="button" class="d-fan-tab' + (i === activeIdx ? ' active' : '') + '" data-dmscreen="' + i + '">' + g.label + '</button>';
        }).join('');
        mediaHtml =
          '<div class="d-modal-stage dark">' +
            '<img id="d-modal-qalb-img" class="phone" src="' + p.gallery[activeIdx].src + '" alt="' + p.title + ' preview" />' +
            '<div class="d-fan-tabs">' + tabs + '</div>' +
          '</div>';
      } else {
        mediaHtml =
          '<div class="d-modal-stage ' + (p.stageClass || 'white') + '">' +
            '<img class="wide" src="' + p.img + '" alt="' + p.title + ' preview" />' +
          '</div>';
      }

      var groupsHtml = (p.groups || []).map(function (g) {
        var lis = g.bullets.map(function (b) { return '<li>' + b + '</li>'; }).join('');
        return '<div class="d-modal-group"><h4>' + g.heading + '</h4><ul>' + lis + '</ul></div>';
      }).join('');

      var chipsHtml = (p.tech || []).map(function (t) {
        return '<span class="d-chip">' + t + '</span>';
      }).join('');

      modalBody.innerHTML =
        '<div class="d-modal-head">' +
          '<div>' +
            '<div class="d-proj-cat" style="margin-bottom:4px;">' + p.category + '</div>' +
            '<h3 style="font-size:21px;font-weight:800;letter-spacing:-0.025em;color:#f4f7fb;margin-bottom:3px;">' + p.title + '</h3>' +
            '<p style="font-size:13px;color:#34d399;font-weight:500;">' + p.tagline + '</p>' +
          '</div>' +
          '<button type="button" class="d-modal-close" id="d-modal-close" aria-label="Close modal">' +
            '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg>' +
          '</button>' +
        '</div>' +
        mediaHtml +
        '<p style="font-size:13.5px;line-height:1.64;color:#c2ccd9;margin-bottom:14px;">' + p.description + '</p>' +
        groupsHtml +
        '<div class="d-chip-row" style="margin:14px 0 18px;">' + chipsHtml + '</div>' +
        '<a class="d-btn d-btn-primary" style="width:100%;" href="' + p.github + '" target="_blank" rel="noopener">View Repository on GitHub →</a>';

      var closeBtn = document.getElementById('d-modal-close');
      if (closeBtn) closeBtn.addEventListener('click', closeModal);

      if (p.isPhone && p.gallery) {
        var mImg = document.getElementById('d-modal-qalb-img');
        var mTabs = modalBody.querySelectorAll('[data-dmscreen]');
        mTabs.forEach(function (t) {
          t.addEventListener('click', function () {
            var idx = parseInt(t.getAttribute('data-dmscreen') || '0', 10);
            mTabs.forEach(function (x) { x.classList.remove('active'); });
            t.classList.add('active');
            if (mImg && p.gallery[idx]) mImg.src = p.gallery[idx].src;
          });
        });
      }

      modalBackdrop.classList.add('open');
      modalBackdrop.setAttribute('aria-hidden', 'false');
      document.body.classList.add('d-lock-scroll');
    }

    if (modalBackdrop) {
      modalBackdrop.addEventListener('click', function (e) {
        if (e.target === modalBackdrop) closeModal();
      });
    }

    root.querySelectorAll('[data-dproject]').forEach(function (el) {
      el.addEventListener('click', function () {
        openModal(el.getAttribute('data-dproject'), 0);
      });
    });

    // 10. Service Card Click -> Pre-select Contact Scope & Smooth Scroll
    var selectedScope = 'Flutter / Cross-Platform App (Android + iOS)';
    var scopePills = root.querySelectorAll('.d-scope-pill');
    function setScope(val) {
      selectedScope = val;
      scopePills.forEach(function (p) {
        p.classList.toggle('active', p.getAttribute('data-dscope') === val);
      });
    }
    scopePills.forEach(function (p) {
      p.addEventListener('click', function () {
        setScope(p.getAttribute('data-dscope'));
      });
    });
    root.querySelectorAll('[data-dservice-scope]').forEach(function (card) {
      card.addEventListener('click', function () {
        setScope(card.getAttribute('data-dservice-scope'));
        var contact = document.getElementById('d-contact');
        if (contact) contact.scrollIntoView({ behavior: 'smooth' });
      });
    });

    // 11. WhatsApp Project Brief Form
    var briefForm = document.getElementById('d-brief-form');
    if (briefForm) {
      briefForm.addEventListener('submit', function (e) {
        e.preventDefault();
        var nEl = document.getElementById('d-name');
        var dEl = document.getElementById('d-details');
        var name = (nEl && nEl.value.trim()) ? nEl.value.trim() : 'a client';
        var details = (dEl && dEl.value.trim()) ? dEl.value.trim() : '';
        var msg = "Hi Hammad! I'm " + name + ". I'd like to discuss a " + selectedScope + ' project.' +
          (details ? '\n\nDetails: ' + details : '');
        window.open('https://wa.me/' + WA_NUM + '?text=' + encodeURIComponent(msg), '_blank', 'noopener');
      });
    }

    // Escape closes modal
    document.addEventListener('keydown', function (e) {
      if (e.key === 'Escape') closeModal();
    });

    // Dynamic year
    var yr = document.getElementById('d-year');
    if (yr) yr.textContent = String(new Date().getFullYear());
  }

  function bootOrDefer() {
    initDesktop();
    window.addEventListener('resize', function () {
      if (window.__SYNC_VIEWPORT_MODE__) window.__SYNC_VIEWPORT_MODE__();
      initDesktop();
    });
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', bootOrDefer);
  } else {
    bootOrDefer();
  }
})();
