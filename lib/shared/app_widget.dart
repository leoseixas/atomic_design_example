import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

import 'helpers/design_system/app_theme.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: Modular.routerConfig,
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
    );
  }
}
