import 'package:flutter/material.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

class InstamartApp extends StatelessWidget {
  const InstamartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Newswiggy Instamart',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRouter.splash,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
