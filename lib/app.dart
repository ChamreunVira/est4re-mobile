import 'package:estore_mobile/core/theme/app_theme.dart';
import 'package:estore_mobile/route/router.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'est4re',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: appRouter,
    );
  }
}
