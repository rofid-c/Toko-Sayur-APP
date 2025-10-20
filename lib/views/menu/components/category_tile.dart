import 'package:flutter/material.dart';

import '../../../core/constants/constants.dart'; // ✅ DIUBAH: hapus network_image karena tidak dipakai lagi

class CategoryTile extends StatelessWidget {
  const CategoryTile({
    super.key,
    required this.imageLink,
    required this.label,
    this.backgroundColor,
    required this.onTap,
  });

  final String imageLink;
  final String label;
  final Color? backgroundColor;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.scaffoldBackground,
      child: InkWell(
        borderRadius: AppDefaults.borderRadius,
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppDefaults.padding * 1),
              decoration: BoxDecoration(
                color: backgroundColor ?? AppColors.textInputBackground,
                shape: BoxShape.circle,
              ),
              child: SizedBox(
                width: 36,
                child: AspectRatio(
                  aspectRatio: 1 / 1,
                  child: Image.asset(
                    // ✅ DIUBAH: dari NetworkImageWithLoader jadi Image.asset
                    imageLink, // ✅ DIUBAH: tetap pakai imageLink tapi untuk asset
                    fit: BoxFit
                        .contain, // ✅ DIUBAH: tetap ditambahkan agar gambar proporsional
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
              maxLines: 1,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
