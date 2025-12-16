import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/components/network_image.dart';
import '../../../core/constants/constants.dart';
import '../../../core/models/product_model.dart';
import '../../../core/providers/cart_provider.dart';

class SingleCartItemTile extends StatelessWidget {
  const SingleCartItemTile({
    super.key,
    required this.product,
  });

  final ProductModel product;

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
                Text(
                  'Rp${product.price}',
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
              // Menggunakan CartProvider untuk menghapus item
              Provider.of<CartProvider>(context, listen: false).removeItem(product);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Item dihapus dari keranjang'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
            icon: const Icon(Icons.delete_outline, color: Colors.red),
          )
        ],
      ),
    );
  }
}
