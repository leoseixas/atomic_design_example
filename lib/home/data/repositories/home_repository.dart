import '../../domain/entities/product.dart';
import '../../domain/usecases/get_eletronics_usecase.dart';
import '../../domain/usecases/get_furniture_usecase.dart';
import '../datasources/home_datasource.dart';

class HomeRepository implements GetEletronicsUsecase, GetFurnitureUsecase {
  final datasource = HomeDatasourceImpl();

  @override
  Future<List<Product>> getEletronics() {
    return datasource.getEletronics();
  }

  @override
  Future<List<Product>> getFurniture() {
    return datasource.getFurniture();
  }
}
