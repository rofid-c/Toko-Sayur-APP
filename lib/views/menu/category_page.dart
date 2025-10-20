import 'package:flutter/material.dart';

import '../../core/components/app_back_button.dart';
import '../../core/components/product_tile_square.dart';
import '../../core/constants/constants.dart';

import '../../core/models/dummy_product_model.dart';

class CategoryProductPage extends StatelessWidget {
  final String category;

  const CategoryProductPage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    List<ProductModel> displayProducts = [];

    // 🔹 FRUITS
    if (category == 'Fruits') {
      displayProducts = Dummy.products.sublist(0, 8);
    }
    // 🔹 VEGETABLES
    else if (category == 'Vegetables') {
      displayProducts = Dummy.products.sublist(8, 16);
    }
    // 🔹 DAGING
    else if (category == 'Daging') {
      displayProducts = Dummy.products.sublist(16, 21);
    }
    // 🔹 PACK (diambil dari Dummy.bundles)
    else if (category == 'Pack') {
      displayProducts = Dummy.bundles.map((bundle) {
        return ProductModel(
          name: bundle.name,
          weight: bundle.weight,
          cover: bundle.cover,
          images: [bundle.cover],
          price: bundle.price,
          mainPrice: bundle.mainPrice,
        );
      }).toList();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(category),
        leading: const AppBackButton(),
      ),
      body: displayProducts.isEmpty
          ? const Center(child: Text('No products found'))
          : GridView.builder(
              padding: const EdgeInsets.only(top: AppDefaults.padding),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.65,
              ),
              itemCount: displayProducts.length,
              itemBuilder: (context, index) {
                return ProductTileSquare(
                  data: displayProducts[index],
                );
              },
            ),
    );
  }
}
