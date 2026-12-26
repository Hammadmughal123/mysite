import 'package:flutter/material.dart';
import 'package:mysite/portfolio/portfolio_page.dart';
import 'package:mysite/portfolio/theme/liquid_theme.dart';

class MySite extends StatelessWidget {
  const MySite({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hammad Ramzan | Mobile App Developer (Flutter · Swift · Kotlin · Java)',
      theme: LiquidTheme.build(),
      home: const PortfolioPage(),
    );
  }
}
