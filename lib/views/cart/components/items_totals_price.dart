import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/components/dotted_divider.dart';
import '../../../core/constants/constants.dart';
import '../../../core/providers/cart_provider.dart';
import 'item_row.dart';

class ItemTotalsAndPrice extends StatelessWidget {
  const ItemTotalsAndPrice({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        if (cart.items.isEmpty) {
          return const SizedBox.shrink();
        }

        // Kalkulasi dari CartProvider
        final totalHarga = cart.totalPrice;
        final totalBarang = cart.totalItems;
        final totalBeratKg = cart.totalWeightKg; // Mengambil total berat dari provider

        // Biaya pengiriman tetap sama
        double biayaPengiriman = totalBeratKg * 1053;
        double totalSemua = totalHarga + biayaPengiriman;

        String beratDisplay;
        if (totalBeratKg < 1 && totalBeratKg > 0) {
          beratDisplay = '${(totalBeratKg * 1000).toStringAsFixed(0)} gm';
        } else {
          beratDisplay = '${totalBeratKg.toStringAsFixed(2)} Kg';
        }

        return Padding(
          padding: const EdgeInsets.all(AppDefaults.padding),
          child: Column(
            children: [
              ItemRow(
                title: 'Total Barang',
                value: '$totalBarang',
              ),
              ItemRow(
                title: 'Berat',
                value: beratDisplay,
              ),
              ItemRow(
                title: 'Harga',
                value: 'Rp ${totalHarga.toStringAsFixed(0)}',
              ),
              ItemRow(
                title: 'Biaya Pengiriman',
                value: 'Rp ${biayaPengiriman.toStringAsFixed(0)}',
              ),
              const DottedDivider(),
              ItemRow(
                title: 'Total Harga',
                value: 'Rp ${totalSemua.toStringAsFixed(0)}',
                isTotal: true, // Menandakan ini adalah total akhir
              ),
            ],
          ),
        );
      },
    );
  }
}
