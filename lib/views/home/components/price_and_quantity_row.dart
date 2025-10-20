import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_defaults.dart';

class PriceAndQuantityRow extends StatelessWidget {
  const PriceAndQuantityRow({
    super.key,
    required this.currentPrice,
    this.orginalPrice,
    required this.quantity,
    this.onQuantityChange,
  });

  final double currentPrice;
  final double? orginalPrice;
  final int quantity;
  final ValueChanged<int>? onQuantityChange;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Price
        Row(
          children: [
            if (orginalPrice != null)
              Text(
                '\$$orginalPrice',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      decoration: TextDecoration.lineThrough,
                    ),
              ),
            const SizedBox(width: AppDefaults.padding / 2),
            Text(
              '\$$currentPrice',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),

        // Quantity
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.placeholder),
            borderRadius: AppDefaults.borderRadius,
          ),
          child: Row(
            children: [
              IconButton(
                onPressed: () {
                  if (quantity > 0 && onQuantityChange != null) {
                    onQuantityChange!(quantity - 1);
                  }
                },
                icon: const Icon(Icons.remove),
                splashRadius: 20,
              ),
              Text(
                '$quantity',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              IconButton(
                onPressed: () {
                  if (onQuantityChange != null) {
                    onQuantityChange!(quantity + 1);
                  }
                },
                icon: const Icon(Icons.add),
                splashRadius: 20,
              ),
            ],
          ),
        )
      ],
    );
  }
}
