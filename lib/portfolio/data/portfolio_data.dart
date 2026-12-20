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
  final String title;
  final String subtitle;
  final String description;
  final List<String> tools;
  final IconData icon;
  final List<Color> accent;

  const ServiceData({
    required this.indexLabel,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.tools,
    required this.icon,
    required this.accent,
  });
}

class ExpertiseData {
  final String title;
  final String description;
  final List<String> technologies;
  final IconData icon;

  const ExpertiseData({
    required this.title,
    required this.description,
    required this.technologies,
    required this.icon,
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

class ProjectData {
  final String title;
  final String category;
  final String tagline;
  final String description;
  final List<String> highlights;
  final List<String> tech;
  final String imageAsset;
  final String githubUrl;

  const ProjectData({
    required this.title,
    required this.category,
    required this.tagline,
    required this.description,
    required this.highlights,
    required this.tech,
    required this.imageAsset,
    required this.githubUrl,
  });
}

class PortfolioData {
  PortfolioData._();

  static const String name = 'Hammad Ramzan';
  static const String brandTag = 'Hammad.dev';
  static const String location = 'Lahore, Pakistan';
  static const String availability = 'Available for Flutter & Mobile Projects';

  static const String heroPortrait = 'assets/imgs/hammad-hero.jpeg';
  static const String studioPortrait = 'assets/imgs/hammad-studio.jpeg';

  static const List<String> roles = [
    'Flutter Mobile Architect',
    'Cross-Platform App Engineer',
    'Firebase & Cloud Integrator',
    'High-Performance Web Developer',
  ];

  static const String heroSummary =
      'Skilled Flutter developer with 3+ years of production experience building ultra-smooth Android, iOS, and web apps powered by clean architecture, real-time cloud backends, and native-grade 60fps UI.';

  static const String aboutBio =
      'I engineer scalable cross-platform mobile applications with Dart, Flutter, GetX, Riverpod, and cloud ecosystems like Firebase & Supabase. From real-time video/voice communication and live GPS tracking to Stripe payments and Play Store / App Store launches, I focus on performance, maintainability, and standout product design.';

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
    StatMetric(value: '3+', label: 'Years Experience'),
    StatMetric(value: '15+', label: 'Apps Shipped'),
    StatMetric(value: '60fps', label: 'Native Feel'),
    StatMetric(value: '2', label: 'Stores Deployed'),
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
      title: 'Android App Development',
      subtitle: 'PLAY STORE PRODUCTION APPS',
      description:
          'High-performance Android applications crafted with Flutter and native bridges, engineered for smooth animations, offline reliability, and Play Store release readiness.',
      tools: ['Flutter', 'Dart', 'Native Android', 'Play Console'],
      icon: Icons.android_rounded,
      accent: [Color(0xFF22D3EE), Color(0xFF3B82F6)],
    ),
    ServiceData(
      indexLabel: '02',
      title: 'iOS App Development',
      subtitle: 'APP STORE READY EXPERIENCES',
      description:
          'Pixel-accurate iOS apps adhering to Apple Human Interface standards, complete with Apple Pay, Push Notifications, deep links, and App Store Connect deployment.',
      tools: ['Flutter', 'Cupertino UI', 'Apple Pay', 'TestFlight'],
      icon: Icons.phone_iphone_rounded,
      accent: [Color(0xFF818CF8), Color(0xFF8B5CF6)],
    ),
    ServiceData(
      indexLabel: '03',
      title: 'Backend & Cloud Integration',
      subtitle: 'REAL-TIME SCALABLE APIS',
      description:
          'End-to-end cloud architecture with Firebase, Supabase, Node.js, and RESTful APIs covering auth, real-time databases, cloud functions, storage, and notifications.',
      tools: ['Firebase', 'Supabase', 'REST API', 'Socket.io'],
      icon: Icons.cloud_done_rounded,
      accent: [Color(0xFF2DD4BF), Color(0xFF06B6D4)],
    ),
    ServiceData(
      indexLabel: '04',
      title: 'Modern Web Development',
      subtitle: 'FAST INTERACTIVE WEB APPS',
      description:
          'Responsive, GPU-accelerated web dashboards, admin panels, and interactive portals designed to pair seamlessly with your mobile ecosystem.',
      tools: ['Flutter Web', 'GPU Shaders', 'Responsive UI', 'REST API'],
      icon: Icons.language_rounded,
      accent: [Color(0xFF38BDF8), Color(0xFF6366F1)],
    ),
  ];

  static const List<ExpertiseData> expertise = [
    ExpertiseData(
      title: 'Real-Time Communication',
      description:
          'Low-latency HD video calling, voice rooms, live streaming, and instant messaging built for high concurrency.',
      technologies: ['ZegoCloud', 'Agora', 'WebRTC', 'Socket.io'],
      icon: Icons.video_call_rounded,
    ),
    ExpertiseData(
      title: 'Cloud & Backend Sync',
      description:
          'Scalable cloud databases, secure OAuth authentication, offline caching, and clean RESTful service layers.',
      technologies: ['Firebase', 'Supabase', 'AWS', 'REST APIs'],
      icon: Icons.cloud_sync_rounded,
    ),
    ExpertiseData(
      title: 'Location & Navigation',
      description:
          'Live GPS courier & ride tracking, custom map markers, route polylines, and geofencing for mobility platforms.',
      technologies: ['Google Maps', 'Live Tracking', 'Geofencing'],
      icon: Icons.location_on_rounded,
    ),
    ExpertiseData(
      title: 'Smart Notifications',
      description:
          'Targeted push notifications, rich media alerts, scheduled local reminders, and deep-linked user re-engagement.',
      technologies: ['FCM', 'OneSignal', 'Local Notifications'],
      icon: Icons.notifications_active_rounded,
    ),
    ExpertiseData(
      title: 'Payment Gateways',
      description:
          'PCI-compliant checkout flows, in-app subscriptions, digital wallets, and multi-currency gateway integrations.',
      technologies: ['Stripe', 'PayPal', 'Razorpay', 'Apple Pay'],
      icon: Icons.payment_rounded,
    ),
    ExpertiseData(
      title: 'Architecture & State',
      description:
          'Modular clean architecture with predictable state management, automated debugging, and long-term maintainability.',
      technologies: ['GetX', 'Riverpod', 'BLoC', 'Provider'],
      icon: Icons.architecture_rounded,
    ),
  ];

  static const List<ExperienceData> experience = [
    ExperienceData(
      company: 'Digixvalley Software House',
      position: 'Flutter Developer',
      duration: 'April 2024 – Present',
      location: 'Lahore, Pakistan',
      type: 'Full-Time',
      current: true,
      description:
          'Architecting and scaling multiple production cross-platform mobile apps in Flutter alongside native mobile integrations. Partnering with product designers and backend engineers to ship high-throughput, crash-free releases across Play Store and App Store.',
      technologies: ['Flutter', 'Dart', 'Firebase', 'GetX', 'Riverpod', 'REST APIs', 'Git'],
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
      type: 'Internship → Full-Time',
      description:
          'Began as a Flutter intern mastering mobile engineering fundamentals, then transitioned into a Junior Developer role building new app modules, resolving production defects, and collaborating in agile sprints.',
      technologies: ['Flutter', 'Dart', 'Debugging', 'Git', 'Team Collaboration'],
    ),
  ];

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
