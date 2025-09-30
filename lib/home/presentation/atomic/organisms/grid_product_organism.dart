import 'package:flutter/material.dart';

import '../../../domain/entities/product.dart';
import '../molecules/card_product_button_molecule.dart';

class GridProductOrganism extends StatelessWidget {
  const GridProductOrganism({required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 1.4,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];

            return CardProductButtonMolecule(
              product: product,
              onTap: () {},
            );
          },
        ),
      ),
    );
  }
}
