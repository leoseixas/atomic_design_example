import 'package:equatable/equatable.dart';

import '../../domain/entities/product.dart';

class FurnitureState extends Equatable {
  const FurnitureState({
    this.isLoading = false,
    this.products = const [],
  });

  final bool isLoading;
  final List<Product> products;

  @override
  List<Object?> get props => [
    isLoading,
    products,
  ];

  FurnitureState copyWith({
    bool? isLoading,
    List<Product>? products,
  }) {
    return FurnitureState(
      isLoading: isLoading ?? this.isLoading,
      products: products ?? this.products,
    );
  }
}
