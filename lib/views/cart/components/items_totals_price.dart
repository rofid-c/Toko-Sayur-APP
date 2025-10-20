import 'package:flutter/material.dart';

import '../../../core/components/dotted_divider.dart';
import '../../../core/constants/constants.dart';
import 'item_row.dart';

class ItemTotalsAndPrice extends StatelessWidget {
  const ItemTotalsAndPrice({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(AppDefaults.padding),
      child: Column(
        children: [
          ItemRow(
            title: 'Total Item',
            value: '8',
          ),
          ItemRow(
            title: 'Weight',
            value: '3.65 Kg',
          ),
          ItemRow(
            title: 'Price',
            value: '\$ 80',
          ),
          ItemRow(
            title: 'Shipping Cost',
            value: '\$ 10.53',
          ),
          DottedDivider(),
          ItemRow(
            title: 'Total Price',
            value: '\$ 90.53',
          ),
        ],
      ),
    );
  }
}
