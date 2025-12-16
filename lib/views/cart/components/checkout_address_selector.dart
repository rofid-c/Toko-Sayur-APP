
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_defaults.dart';
import '../../profile/address/address_page.dart';

class AddressSelector extends StatefulWidget {
  const AddressSelector({super.key});

  @override
  State<AddressSelector> createState() => _AddressSelectorState();
}

class _AddressSelectorState extends State<AddressSelector> {
  late Future<List<Map<String, dynamic>>> _addressesFuture;
  Map<String, dynamic>? _selectedAddress;
  final _supabase = Supabase.instance.client;

  @override
  void initState() {
    super.initState();
    _addressesFuture = _fetchAddresses();
  }

  Future<List<Map<String, dynamic>>> _fetchAddresses() async {
    try {
      final userId = _supabase.auth.currentUser!.id;
      // PERBAIKAN: Menghapus .execute()
      final response = await _supabase
          .from('user_addresses')
          .select()
          .eq('user_id', userId)
          .order('is_default', ascending: false);

      final addresses = (response as List).map((e) => e as Map<String, dynamic>).toList();

      if (mounted && addresses.isNotEmpty) {
        setState(() {
          _selectedAddress = addresses.firstWhere((a) => a['is_default'] == true, orElse: () => addresses.first);
        });
      }
      return addresses;
    } catch (e) {
      debugPrint('Gagal mengambil alamat di checkout: $e');
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppDefaults.padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Alamat Pengiriman',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () async {
                  // PERBAIKAN: Menghapus 'const' dari AddressPage()
                  await Navigator.push(context, MaterialPageRoute(builder: (context) => AddressPage()));
                  if (mounted) {
                    setState(() {
                      _addressesFuture = _fetchAddresses();
                    });
                  }
                },
                child: const Text('Ubah'),
              ),
            ],
          ),
          const SizedBox(height: AppDefaults.padding / 2),
          FutureBuilder<List<Map<String, dynamic>>>(
            future: _addressesFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator(strokeWidth: 2));
              }
              if (_selectedAddress == null) {
                return const Text('Tidak ada alamat pengiriman. Silakan tambahkan.');
              }

              final address = _selectedAddress!;
              return Container(
                padding: const EdgeInsets.all(AppDefaults.padding),
                decoration: BoxDecoration(
                  borderRadius: AppDefaults.borderRadius,
                  border: Border.all(color: AppColors.placeholder, width: 0.5),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.location_on_outlined, color: AppColors.primary),
                    const SizedBox(width: AppDefaults.padding),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            address['label'] as String? ?? 'Alamat',
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${address['full_name'] as String? ?? ''} | ${address['phone_number'] as String? ?? ''}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${address['address_line_1'] as String? ?? ''}, ${address['city'] as String? ?? ''}',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
