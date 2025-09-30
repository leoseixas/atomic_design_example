import 'package:flutter_modular/flutter_modular.dart';

import '../home/home_module.dart';

class AppModule extends Module {
  static const String routePath = '';

  @override
  void routes(r) {
    r.redirect(Modular.initialRoute, to: HomeModule.routePath);
    r.module(HomeModule.moduleName, module: HomeModule());
  }
}
