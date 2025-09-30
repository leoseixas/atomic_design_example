import '../../domain/entities/product.dart';
import '../mappers/product_mapper.dart';
import '../mocks/electronics_mock.dart';
import '../mocks/furniture_mock.dart';

abstract class HomeDatasource {
  Future<List<Product>> getEletronics();
  Future<List<Product>> getFurniture();
}

class HomeDatasourceImpl implements HomeDatasource {
  @override
  Future<List<Product>> getEletronics() async {
    await Future.delayed(const Duration(seconds: 2));
    return ProductMapper.fromListMap(electronicsMock['data']);
  }

  @override
  Future<List<Product>> getFurniture() async {
    await Future.delayed(const Duration(seconds: 2));
    return ProductMapper.fromListMap(furnitureMock['data']);
  }
}
