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
            title: 'Total Barang',
            value: '8',
          ),
          ItemRow(
            title: 'Berat',
            value: '3.65 Kg',
          ),
          ItemRow(
            title: 'Harga',
            value: 'Rp 80',
          ),
          ItemRow(
            title: 'Biaya Pengiriman',
            value: 'Rp 10.53',
          ),
          DottedDivider(),
          ItemRow(
            title: 'Total Harga',
            value: 'Rp 90.53',
          ),
        ],
      ),
    );
  }
}
