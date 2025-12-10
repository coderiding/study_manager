// App 启动、路由注册

import 'package:flutter/material.dart';
import 'router/app_router.dart';
import 'core/theme/app_theme.dart';

class StudyApp extends StatelessWidget {
  const StudyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Study Manager',
      theme: AppTheme.light,
      routerConfig: AppRouter.router,
    );
  }
}
