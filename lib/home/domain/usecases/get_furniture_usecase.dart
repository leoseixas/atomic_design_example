import '../entities/product.dart';

abstract class GetFurnitureUsecase {
  Future<List<Product>> getFurniture();
}
