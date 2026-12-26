import 'package:flutter/material.dart';

class StatMetric {
  final String value;
  final String label;
  const StatMetric({required this.value, required this.label});
}

class EducationEntry {
  final String degree;
  final String school;
  final String detail;
  const EducationEntry({
    required this.degree,
    required this.school,
    required this.detail,
  });
}

class ServiceData {
  final String indexLabel;
  final String shortLabel;
  final String title;
  final String subtitle;
  final String description;
  final List<String> deliverables;
  final List<String> tools;
  final String metricValue;
  final String metricLabel;
  final IconData icon;
  final List<Color> accent;

  const ServiceData({
    required this.indexLabel,
    required this.shortLabel,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.deliverables,
    required this.tools,
    required this.metricValue,
    required this.metricLabel,
    required this.icon,
    required this.accent,
  });
}

class ExpertiseData {
  final String indexLabel;
  final String category;
  final String badge;
  final String title;
  final String description;
  final List<String> technologies;
  final IconData icon;
  final Color accent;

  const ExpertiseData({
    required this.indexLabel,
    required this.category,
    required this.badge,
    required this.title,
    required this.description,
    required this.technologies,
    required this.icon,
    required this.accent,
  });
}

class ExperienceData {
  final String company;
  final String position;
  final String duration;
  final String location;
  final String type;
  final String description;
  final List<String> technologies;
  final bool current;

  const ExperienceData({
    required this.company,
    required this.position,
    required this.duration,
    required this.location,
    required this.type,
    required this.description,
    required this.technologies,
    this.current = false,
  });
}

class ProjectFeatureGroup {
  final String heading;
  final List<String> bullets;

  const ProjectFeatureGroup({
    required this.heading,
    required this.bullets,
  });
}

class ProjectData {
  final String title;
  final String category;
  final String tagline;
  final String description;
  final List<String> highlights;
  final List<String> tech;
  final String imageAsset;
  final String? iconAsset;
  final List<String> galleryAssets;
  final List<ProjectFeatureGroup> featureGroups;
  final String githubUrl;

  const ProjectData({
    required this.title,
    required this.category,
    required this.tagline,
    required this.description,
    required this.highlights,
    required this.tech,
    required this.imageAsset,
    this.iconAsset,
    this.galleryAssets = const [],
    this.featureGroups = const [],
    required this.githubUrl,
  });
}

class PortfolioData {
  PortfolioData._();

  static const String name = 'Hammad Ramzan';
  static const String brandTag = 'Hammad.dev';
  static const String location = 'Lahore, Pakistan';
  static const String availability =
      'Available for Mobile & Cross-Platform Projects';

  static const String heroPortrait = 'assets/imgs/hammad-hero.jpeg';
  static const String studioPortrait = 'assets/imgs/hammad-studio.jpeg';

  static const List<String> roles = [
    'Mobile Systems Architect',
    'Flutter & Dart Specialist',
    'Native iOS Engineer (Swift)',
    'Native Android Engineer (Kotlin · Java)',
    'Firebase & Cloud Integrator',
  ];

  static const String heroSummary =
      'Mobile engineer with 3+ years of production experience building ultra-smooth cross-platform apps in Flutter and native apps in Swift (iOS), Kotlin & Java (Android) — engineered with clean architecture and real-time cloud backends.';

  static const String aboutBio =
      'I engineer scalable mobile applications across Flutter (Dart), Native iOS (Swift & SwiftUI), and Native Android (Kotlin & Java) with GetX, Riverpod, Firebase, and Supabase. From real-time video/voice calling and live GPS tracking to Stripe payments and Play Store / App Store launches, I focus on 60fps performance and standout product design.';

  static const String email = 'hammadramzan2068@gmail.com';
  static const String emailUrl = 'mailto:hammadramzan2068@gmail.com';
  static const String phoneDisplay = '+92 316 0382068';
  static const String phoneUrl = 'tel:+923160382068';
  static const String whatsappNumber = '923160382068';
  static const String whatsappUrl = 'https://wa.me/923160382068';
  static const String githubUrl = 'https://github.com/Hammadmughal123';
  static const String linkedinUrl =
      'https://www.linkedin.com/in/hammad-ramzan-8908aa27a';
  static const String instagramUrl = 'https://www.instagram.com/hammadramzan20/';

  static const List<StatMetric> stats = [
    StatMetric(value: '3+', label: 'Years Exp.'),
    StatMetric(value: '15+', label: 'Apps Shipped'),
    StatMetric(value: '4', label: 'Mobile Stacks'),
    StatMetric(value: '60fps', label: 'Native Feel'),
  ];

  static const List<EducationEntry> education = [
    EducationEntry(
      degree: 'BS Information Technology (BS IT)',
      school: 'Virtual University of Pakistan',
      detail: 'Hafizabad Campus',
    ),
    EducationEntry(
      degree: 'FSc (Pre-Engineering / CS)',
      school: 'Gift College Hafizabad',
      detail: 'Completed Jan 2023',
    ),
  ];

  static const List<String> techMarquee = [
    'Flutter',
    'Dart',
    'Swift',
    'SwiftUI',
    'Kotlin',
    'Java',
    'Jetpack Compose',
    'Google AdMob',
    'Meta Ads',
    'Play Billing',
    'StoreKit',
    'RevenueCat',
    'Firebase',
    'Supabase',
    'GetX',
    'Riverpod',
    'BLoC',
    'REST APIs',
    'WebRTC',
    'ZegoCloud',
    'Agora',
    'Socket.io',
    'Google Maps',
    'Stripe',
    'OneSignal',
    'App Store',
    'Play Store',
    'Git & GitHub',
  ];

  static const List<ServiceData> services = [
    ServiceData(
      indexLabel: '01',
      shortLabel: 'Android',
      title: 'Android App Development',
      subtitle: 'KOTLIN · JAVA · FLUTTER',
      description:
          'High-performance native Android apps in Kotlin & Java as well as cross-platform Flutter builds — engineered for 60fps UX, offline reliability, and Play Store production releases.',
      deliverables: [
        'Native Kotlin / Java (Jetpack & MVVM) or modular Flutter architecture',
        'Background services, hardware sensors, custom SDKs & platform bridges',
        'Signed AAB pipelines, ProGuard optimization & Play Console release',
      ],
      tools: ['Kotlin', 'Java', 'Flutter', 'Play Console'],
      metricValue: '99.8%',
      metricLabel: 'Crash-Free Sessions',
      icon: Icons.android_rounded,
      accent: [Color(0xFF22D3EE), Color(0xFF3B82F6)],
    ),
    ServiceData(
      indexLabel: '02',
      shortLabel: 'iOS',
      title: 'iOS App Development',
      subtitle: 'SWIFT · SWIFTUI · FLUTTER',
      description:
          'Pixel-accurate native iOS apps in Swift & SwiftUI alongside Flutter builds adhering to Apple HIG, complete with Apple Pay, APNs Push, Universal Links, and App Store deployment.',
      deliverables: [
        'Native Swift / SwiftUI or Cupertino Flutter UI with Apple HIG polish',
        'Apple Pay, Sign in with Apple, Universal Links & APNs setup',
        'TestFlight beta tracks, provisioning & App Store review compliance',
      ],
      tools: ['Swift', 'SwiftUI', 'Flutter', 'TestFlight'],
      metricValue: '60fps',
      metricLabel: 'Native Metal Render',
      icon: Icons.phone_iphone_rounded,
      accent: [Color(0xFF818CF8), Color(0xFF8B5CF6)],
    ),
    ServiceData(
      indexLabel: '03',
      shortLabel: 'Cloud & API',
      title: 'Backend & Cloud Integration',
      subtitle: 'REAL-TIME SCALABLE APIS',
      description:
          'End-to-end cloud architecture with Firebase, Supabase, Node.js, and RESTful APIs covering auth, real-time databases, cloud functions, storage, and notifications.',
      deliverables: [
        'Role-based OAuth / JWT authentication & row-level security',
        'Real-time WebSockets, Firestore sync & offline-first caching',
        'Stripe / payment webhooks, FCM push routing & cloud functions',
      ],
      tools: ['Firebase', 'Supabase', 'REST API', 'Socket.io'],
      metricValue: '<35ms',
      metricLabel: 'Realtime Sync Latency',
      icon: Icons.cloud_done_rounded,
      accent: [Color(0xFF2DD4BF), Color(0xFF06B6D4)],
    ),
    ServiceData(
      indexLabel: '04',
      shortLabel: 'Modern Web',
      title: 'Modern Web Development',
      subtitle: 'FAST INTERACTIVE WEB APPS',
      description:
          'Responsive, GPU-accelerated web dashboards, admin panels, and interactive portals designed to pair seamlessly with your mobile ecosystem.',
      deliverables: [
        'Responsive desktop-to-mobile admin dashboards & SaaS portals',
        'Custom GLSL GPU shaders, micro-interactions & sub-second UX',
        'SEO-clean routing, CDN edge deployment & shared API contracts',
      ],
      tools: ['Flutter Web', 'GPU Shaders', 'Responsive UI', 'REST API'],
      metricValue: '100%',
      metricLabel: 'Responsive Breakpoints',
      icon: Icons.language_rounded,
      accent: [Color(0xFF38BDF8), Color(0xFF6366F1)],
    ),
  ];

  static const List<ExpertiseData> expertise = [
    ExpertiseData(
      indexLabel: '01',
      category: 'Monetization',
      badge: 'AD REVENUE',
      title: 'Ads & App Monetization',
      description:
          'High-eCPM monetization pipelines with Google AdMob and Meta Audience Network — native, banner, interstitial, rewarded ads & waterfall mediation.',
      technologies: ['Google AdMob', 'Meta Ads', 'Mediation', 'Rewarded Ads'],
      icon: Icons.monetization_on_rounded,
      accent: Color(0xFF34D399),
    ),
    ExpertiseData(
      indexLabel: '02',
      category: 'Monetization',
      badge: 'IAP & PAY',
      title: 'In-App Purchases & Payments',
      description:
          'Native Android Google Play Billing & iOS StoreKit subscriptions, consumables, receipt validation, RevenueCat paywalls, plus Stripe & Apple Pay.',
      technologies: ['Play Billing', 'iOS StoreKit', 'RevenueCat', 'Stripe'],
      icon: Icons.workspace_premium_rounded,
      accent: Color(0xFFFBBF24),
    ),
    ExpertiseData(
      indexLabel: '03',
      category: 'Core & Native',
      badge: 'ARCHITECTURE',
      title: 'Native & Flutter Architecture',
      description:
          'Modular clean architecture across Flutter, Swift (iOS), and Kotlin / Java (Android) with predictable state layers and long-term maintainability.',
      technologies: ['Flutter', 'Swift · Kotlin', 'Riverpod', 'BLoC · GetX'],
      icon: Icons.architecture_rounded,
      accent: Color(0xFF22D3EE),
    ),
    ExpertiseData(
      indexLabel: '04',
      category: 'Cloud & Live',
      badge: 'LOW LATENCY',
      title: 'Real-Time Communication',
      description:
          'Low-latency HD video calling, voice rooms, live streaming, and instant WebSocket messaging engineered for high-concurrency mobile apps.',
      technologies: ['ZegoCloud', 'Agora', 'WebRTC', 'Socket.io'],
      icon: Icons.video_call_rounded,
      accent: Color(0xFF38BDF8),
    ),
    ExpertiseData(
      indexLabel: '05',
      category: 'Cloud & Live',
      badge: 'CLOUD SYNC',
      title: 'Cloud & Backend Sync',
      description:
          'Scalable cloud databases, secure OAuth / JWT authentication, offline-first caching, cloud functions, and clean RESTful service layers.',
      technologies: ['Firebase', 'Supabase', 'AWS', 'REST APIs'],
      icon: Icons.cloud_sync_rounded,
      accent: Color(0xFF818CF8),
    ),
    ExpertiseData(
      indexLabel: '06',
      category: 'Core & Native',
      badge: 'GEO & PUSH',
      title: 'Maps, Tracking & Smart Push',
      description:
          'Live GPS courier & ride tracking, custom map markers, geofencing, plus targeted FCM / OneSignal rich push alerts & deep-link engagement.',
      technologies: ['Google Maps', 'Geofencing', 'FCM', 'OneSignal'],
      icon: Icons.location_on_rounded,
      accent: Color(0xFFA78BFA),
    ),
  ];

  static const List<ExperienceData> experience = [
    ExperienceData(
      company: 'Digixvalley Software House',
      position: 'Mobile Application Developer (Flutter · Native)',
      duration: 'April 2024 – Present',
      location: 'Lahore, Pakistan',
      type: 'Full-Time',
      current: true,
      description:
          'Architecting and scaling production cross-platform Flutter apps alongside native iOS (Swift) and native Android (Kotlin & Java) modules. Partnering with designers and backend teams to ship crash-free releases across Play Store and App Store.',
      technologies: ['Flutter', 'Swift', 'Kotlin', 'Java', 'Firebase', 'Riverpod', 'REST APIs'],
    ),
    ExperienceData(
      company: 'Funzsoft Software House',
      position: 'Junior Flutter Developer',
      duration: 'August 2023 – February 2024',
      location: 'Lahore, Pakistan',
      type: 'Full-Time',
      description:
          'Built and shipped multiple client-facing mobile applications with strong emphasis on UI responsiveness, smooth frame rates, REST API integration, and clean maintainable codebases.',
      technologies: ['Flutter', 'Dart', 'UI/UX', 'API Integration', 'State Management'],
    ),
    ExperienceData(
      company: 'Orion Techz Software House',
      position: 'Junior Flutter Developer',
      duration: 'February 2023 – July 2023',
      location: 'Hafizabad, Pakistan',
      type: 'Internship to Full-Time',
      description:
          'Began as a Flutter intern mastering mobile engineering fundamentals, then transitioned into a Junior Developer role building new app modules, resolving production defects, and collaborating in agile sprints.',
      technologies: ['Flutter', 'Dart', 'Debugging', 'Git', 'Team Collaboration'],
    ),
  ];

  static const ProjectData flagshipProject = ProjectData(
    title: 'Qalb-e-Huda',
    category: 'Latest Flagship App',
    tagline: 'Heart of Guidance · Offline-First Quran, Hadith & Masnoon Duas Companion',
    description:
        'Qalb-e-Huda (Heart of Guidance) is a calm, offline-first Islamic companion designed for daily Quran recitation, authentic Hadith study, and Masnoon Duas — crafted with zero clutter and soothing Light & Night Dark reading modes.',
    highlights: [
      'Book-style 114 Surahs & 30 Juz Mushaf with RTL page flip, pinch-zoom, IndoPak & Uthmani scripts',
      'Full-Surah & Ayah-by-Ayah audio from 6 renowned Qaris + Urdu & English Tafsir Ibn Kathir',
      '7 Authentic Hadith books (Bukhari, Muslim, Abu Dawud, Tirmidhi, Nasa\'i, Ibn Majah, Muwatta) — full offline search',
      'Categorized Masnoon Duas, global cross-app search & optional Email / Google Sign-In',
    ],
    tech: ['Flutter', 'Offline-First DB', '6 Qaris Audio', 'Tafsir & Search', 'Firebase Auth'],
    imageAsset: 'assets/imgs/qalb_home.jpg',
    iconAsset: 'assets/imgs/qalb_icon.jpg',
    galleryAssets: [
      'assets/imgs/qalb_home.jpg',
      'assets/imgs/qalb_hadith.jpg',
      'assets/imgs/qalb_duas.jpg',
    ],
    featureGroups: [
      ProjectFeatureGroup(
        heading: 'HOLY QURAN — BOOK-STYLE MUSHAF & AUDIO',
        bullets: [
          'Read all 114 Surahs and 30 Juz (Paras) like a real Mushaf with smooth right-to-left page flipping and pinch-to-zoom.',
          'Tap any Ayah for Urdu & English translations, Tafsir Ibn Kathir (Urdu & English), instant verse copy, or bookmarks.',
          'Full-Surah and Ayah-by-Ayah recitations from 6 renowned Qaris (Alafasy, Abdul Basit, Maher Al Muaiqly, Al-Shuraim, Al-Husary, As-Sudais).',
          'Switch between IndoPak and Uthmani scripts with adjustable Arabic/Urdu font sizes and automatic Last Read resume.',
        ],
      ),
      ProjectFeatureGroup(
        heading: 'AUTHENTIC HADITH COLLECTIONS',
        bullets: [
          'Major authentic collections: Sahih al-Bukhari, Sahih Muslim, Sunan Abi Dawud, Jami at-Tirmidhi, Sunan an-Nasa\'i, Sunan Ibn Majah, and Muwatta Malik.',
          'One-time book download for fast offline reading in Arabic, Urdu, and English.',
          'Instant offline search by topic, keyword, or Hadith number, plus dedicated Hadith Bookmarks.',
        ],
      ),
      ProjectFeatureGroup(
        heading: 'DAILY DUAS, ADHKAR & PEACEFUL UX',
        bullets: [
          'Categorized authentic Duas for Morning & Evening, Prayer, Daily Routine, Travel, Forgiveness, and Healing & Protection.',
          'Arabic text with Urdu & English translations, references, 1-tap copy, and saved Dua Bookmarks.',
          'Light Mode and soothing Night Reading Dark Mode, fast global search, and core features usable freely without mandatory login (optional Email or Google Sign-In).',
        ],
      ),
    ],
    githubUrl: 'https://github.com/Hammadmughal123',
  );

  static const List<ProjectData> projects = [
    ProjectData(
      title: 'Social Media Platform',
      category: 'Flutter App',
      tagline: 'Real-time feed, stories, instant chat & media sharing',
      description:
          'A full-featured cross-platform social networking application built with Flutter and Firebase, delivering real-time feeds, rich media uploads, interactive notifications, and smooth gesture navigation.',
      highlights: [
        'Real-time Firestore feed & instant messaging',
        'Optimized image caching & smooth 60fps scrolling',
        'Push notifications via Firebase Cloud Messaging',
      ],
      tech: ['Flutter', 'Firebase', 'FCM', 'GetX'],
      imageAsset: 'assets/imgs/02.jpg',
      githubUrl: 'https://github.com/Hammadmughal123',
    ),
    ProjectData(
      title: 'Enterprise CRM System UI',
      category: 'UI/UX System',
      tagline: 'Analytics-driven pipeline & client operations interface',
      description:
          'A sleek, high-clarity Customer Relationship Management design system and Flutter dashboard interface featuring deal pipelines, lead velocity analytics, and modular responsive components.',
      highlights: [
        'Modular component architecture & dark/light tokens',
        'Interactive KPI cards & real-time pipeline boards',
        'Adaptive layout across desktop, tablet, and mobile',
      ],
      tech: ['Flutter', 'Figma', 'Responsive UI', 'Charts'],
      imageAsset: 'assets/imgs/1.jpeg',
      githubUrl: 'https://github.com/Hammadmughal123',
    ),
    ProjectData(
      title: 'Smart Fitness & Workout App',
      category: 'Health & Fitness',
      tagline: 'Guided routines, timers, progress rings & workout tracking',
      description:
          'A dynamic fitness companion app crafted in Flutter with custom workout intervals, animated progress telemetry, local persistence, and motivational daily streak reminders.',
      highlights: [
        'Custom animated timers & calorie tracking',
        'Offline-first workout plans with local storage',
        'Personalized local push reminders & milestones',
      ],
      tech: ['Flutter', 'Dart', 'Local Storage', 'Animations'],
      imageAsset: 'assets/imgs/03.jpg',
      githubUrl: 'https://github.com/Hammadmughal123',
    ),
    ProjectData(
      title: 'Botanical Commerce App',
      category: 'E-Commerce',
      tagline: 'Editorial plant shopping with fluid hero transitions',
      description:
          'A refined mobile storefront experience built in Flutter showcasing fluid hero animations, smart plant care cards, instant search filters, and an effortless cart & checkout flow.',
      highlights: [
        'Shared-element hero transitions & micro-interactions',
        'Clean cart state management & filterable catalog',
        'Stripe-ready checkout UX architecture',
      ],
      tech: ['Flutter', 'Riverpod', 'Custom UI', 'Stripe'],
      imageAsset: 'assets/imgs/04.jpg',
      githubUrl: 'https://github.com/Hammadmughal123',
    ),
  ];
}
