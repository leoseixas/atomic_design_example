import '../entities/product.dart';

abstract class GetEletronicsUsecase {
  Future<List<Product>> getEletronics();
}
