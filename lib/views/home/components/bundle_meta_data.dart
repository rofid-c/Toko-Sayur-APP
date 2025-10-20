import 'package:flutter/material.dart';

// ✅ DIUBAH: Tambah parameter untuk weight, size, items
class BundleMetaData extends StatelessWidget {
  final String weight;
  final String size;
  final int items;

  const BundleMetaData({
    super.key,
    required this.weight,
    required this.size,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Text(
                weight,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
              ),
              const Text('Weight'),
            ],
          ),
          Column(
            children: [
              Text(
                size,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
              ),
              const Text('Size'),
            ],
          ),
          Column(
            children: [
              Text(
                items.toString(),
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
              ),
              const Text('Items'),
            ],
          ),
        ],
      ),
    );
  }
}
