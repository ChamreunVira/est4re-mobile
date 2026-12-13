import 'package:estore_mobile/core/theme/app_theme.dart';
import 'package:estore_mobile/features/welcome/welcome_screen.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: WelcomeScreen(),
    );
  }
}
