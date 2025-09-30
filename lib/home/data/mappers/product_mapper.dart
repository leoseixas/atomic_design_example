import '../../domain/entities/product.dart';

class ProductMapper {
  static List<Product> fromListMap(List<Map<String, dynamic>> map) {
    final result = map.map((json) => _fromMap(json)).toList();
    return result;
  }

  static Product _fromMap(Map<String, dynamic> map) {
    return Product(
      image: map['image'],
      name: map['name'],
      description: map['description'],
      price: map['price'],
    );
  }
}
