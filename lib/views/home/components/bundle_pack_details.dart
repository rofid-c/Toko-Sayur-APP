import 'package:flutter/material.dart';

import '../../../core/components/network_image.dart';
import '../../../core/constants/constants.dart';

class PackDetails extends StatelessWidget {
  final List<Map<String, String>> packItems;

  const PackDetails({
    super.key,
    required this.packItems, // ✅ DIUBAH: Diterima dari luar
  });

  bool _isUrl(String path) {
    return path.startsWith('http://') || path.startsWith('https://');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: MediaQuery.of(context).size.width * 0.25),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Pack Details',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
            ),
          ),
          ...packItems.map((item) => ListTile(
                leading: AspectRatio(
                  aspectRatio: 1 / 1,
                  child: _isUrl(item['image']!)
                      ? NetworkImageWithLoader(item['image']!)
                      : Image.asset(item['image']!, fit: BoxFit.cover),
                ),
                title: Text(item['name'] ?? ''),
                trailing: Text(
                  item['quantity'] ?? '',
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: Colors.black),
                ),
              )),
          const SizedBox(height: AppDefaults.padding),
        ],
      ),
    );
  }
}
