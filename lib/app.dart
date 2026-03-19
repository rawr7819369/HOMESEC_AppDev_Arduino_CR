import 'package:flutter/material.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

class HomeSecApp extends StatelessWidget {
  HomeSecApp({super.key});

  final _router = buildAppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'HomeSec',
      theme: AppTheme.dark(),
      routerConfig: _router,
    );
  }
}

