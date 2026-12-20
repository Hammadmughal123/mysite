import 'package:flutter/material.dart';
import 'package:mysite/portfolio/portfolio_page.dart';
import 'package:mysite/portfolio/theme/liquid_theme.dart';

class MySite extends StatelessWidget {
  const MySite({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hammad Ramzan | Flutter & Mobile Developer',
      theme: LiquidTheme.build(),
      home: const PortfolioPage(),
    );
  }
}
