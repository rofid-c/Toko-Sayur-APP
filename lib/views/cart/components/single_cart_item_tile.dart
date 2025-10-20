import 'package:flutter/material.dart';
import 'package:grocery/core/data/cart_data.dart';

import '../../../core/components/network_image.dart';
import '../../../core/constants/constants.dart';
import '../../../core/models/dummy_product_model.dart';

class SingleCartItemTile extends StatelessWidget {
  const SingleCartItemTile({
    super.key,
    required this.product,
    required this.index,
  });

  final ProductModel product;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: AppDefaults.padding, vertical: AppDefaults.padding / 2),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            height: 80,
            child: product.cover.startsWith('http')
                ? NetworkImageWithLoader(
                    product.cover,
                    fit: BoxFit.contain,
                  )
                : Image.asset(
                    product.cover,
                    fit: BoxFit.contain,
                  ),
          ),
          const SizedBox(width: AppDefaults.padding),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: Theme.of(context).textTheme.titleMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(product.weight ?? ''),
                Text(
                  '\$${product.price}',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(color: Colors.black),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              final updatedCartItems =
                  List<ProductModel>.from(cartItemsNotifier.value);
              updatedCartItems.removeAt(index);
              cartItemsNotifier.value = updatedCartItems;
            },
            icon: const Icon(Icons.delete_outline, color: Colors.red),
          )
        ],
      ),
    );
  }
}
