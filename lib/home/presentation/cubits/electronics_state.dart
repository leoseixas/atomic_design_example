import 'package:equatable/equatable.dart';

import '../../domain/entities/product.dart';

class ElectronicsState extends Equatable {
  const ElectronicsState({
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

  ElectronicsState copyWith({
    bool? isLoading,
    List<Product>? products,
  }) {
    return ElectronicsState(
      isLoading: isLoading ?? this.isLoading,
      products: products ?? this.products,
    );
  }
}
