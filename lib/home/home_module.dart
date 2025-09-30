import 'package:flutter_modular/flutter_modular.dart';

import '../shared/app_module.dart';
import 'data/datasources/home_datasource.dart';
import 'data/repositories/home_repository.dart';
import 'domain/usecases/get_eletronics_usecase.dart';
import 'domain/usecases/get_furniture_usecase.dart';
import 'presentation/cubits/electronics_cubit.dart';
import 'presentation/cubits/furniture_cubit.dart';
import 'presentation/pages/electronics_page.dart';
import 'presentation/pages/furniture_page.dart';

class HomeModule extends Module {
  static const moduleName = '/home_module';
  static const routePath = AppModule.routePath + moduleName;

  @override
  void binds(i) {
    //datasource
    i.addLazySingleton<HomeDatasource>(() => HomeDatasourceImpl());

    //repositories
    i.addLazySingleton(() => HomeRepository());

    //usecases
    i.addLazySingleton<GetEletronicsUsecase>(() => i<HomeRepository>());
    i.addLazySingleton<GetFurnitureUsecase>(() => i<HomeRepository>());

    //cubits
    i.addLazySingleton(() => ElectronicsCubit(getEletronicsUsecase: i()));
    i.addLazySingleton(() => FurnitureCubit(getFurnitureUsecase: i()));
  }

  @override
  void routes(r) {
    super.routes(r);
    r.redirect(HomeModule.routePath, to: FurniturePage.routePath);
    // r.redirect(HomeModule.routePath, to: ElectronicsPage.routePath);
    r.child(ElectronicsPage.routeName, child: (_) => const ElectronicsPage());
    r.child(FurniturePage.routeName, child: (_) => const FurniturePage());
  }
}
