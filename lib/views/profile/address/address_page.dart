
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/components/app_back_button.dart';
import '../../../core/components/app_radio.dart';
import '../../../core/constants/constants.dart';
import 'new_address_page.dart';

class AddressPage extends StatefulWidget {
  const AddressPage({super.key});

  @override
  State<AddressPage> createState() => _AddressPageState();
}

class _AddressPageState extends State<AddressPage> {
  late Future<List<Map<String, dynamic>>> _addressesFuture;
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
          .order('id', ascending: true);
      // Flutter Linter akan menganggap ini sebagai List<dynamic> jadi kita perlu cast
      return (response as List).map((e) => e as Map<String, dynamic>).toList();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Gagal mengambil alamat: ${e.toString()}"),
          backgroundColor: Colors.red,
        ));
      }
      return [];
    }
  }

  void _refreshAddresses() {
    setState(() {
      _addressesFuture = _fetchAddresses();
    });
  }

  Future<void> _deleteAddress(dynamic addressId) async {
    try {
      // PERBAIKAN: Menghapus .execute()
      await _supabase.from('user_addresses').delete().eq('id', addressId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Alamat berhasil dihapus'),
          backgroundColor: Colors.green,
        ));
      }
      _refreshAddresses();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Gagal menghapus alamat: ${e.toString()}"),
          backgroundColor: Colors.red,
        ));
      }
    }
  }

  void _navigateAndRefresh(Widget page) async {
    final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => page));
    if (result == true && mounted) {
      _refreshAddresses();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cardColor,
      appBar: AppBar(
        leading: const AppBackButton(),
        title: const Text('Alamat Pengiriman'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            // PERBAIKAN: Menghapus 'const' dari NewAddressPage()
            onPressed: () => _navigateAndRefresh(NewAddressPage()),
          ),
        ],
      ),
      body: Container(
        margin: const EdgeInsets.all(AppDefaults.margin),
        padding: const EdgeInsets.all(AppDefaults.padding),
        decoration: BoxDecoration(
          color: AppColors.scaffoldBackground,
          borderRadius: AppDefaults.borderRadius,
        ),
        child: FutureBuilder<List<Map<String, dynamic>>>(
          future: _addressesFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(
                  child: Text('Belum ada alamat. Silakan tambahkan.'));
            }

            final addresses = snapshot.data!;
            return ListView.separated(
              itemCount: addresses.length,
              itemBuilder: (context, index) {
                final address = addresses[index];
                return AddressTile(
                  label: address['label'] as String? ?? 'Rumah',
                  address:
                      '${address['address_line_1'] as String? ?? ''}, ${address['city'] as String? ?? ''}',
                  number: address['phone_number'] as String? ?? '',
                  isActive: address['is_default'] as bool? ?? false,
                  onDelete: () async {
                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Konfirmasi Hapus'),
                        content: const Text('Anda yakin ingin menghapus alamat ini?'),
                        actions: [
                          TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text('Batal')),
                          TextButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text('Hapus')),
                        ],
                      ),
                    );
                    if (confirm == true) {
                      await _deleteAddress(address['id']);
                    }
                  },
                  onEdit: () => _navigateAndRefresh(NewAddressPage(address: address)),
                );
              },
              separatorBuilder: (context, index) => const Divider(thickness: 0.2),
            );
          },
        ),
      ),
    );
  }
}

class AddressTile extends StatelessWidget {
  // PERBAIKAN: Menghapus 'const' dari konstruktor ini
  AddressTile({
    super.key,
    required this.address,
    required this.label,
    required this.number,
    required this.isActive,
    required this.onDelete,
    required this.onEdit,
  });

  final String address;
  final String label;
  final String number;
  final bool isActive;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppRadio(isActive: isActive),
          const SizedBox(width: AppDefaults.padding),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.black)),
                const SizedBox(height: 4),
                Text(address),
                const SizedBox(height: 4),
                Text(number, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.black)),
              ],
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: onEdit,
                icon: SvgPicture.asset(AppIcons.edit),
                constraints: const BoxConstraints(),
                iconSize: 14,
              ),
              const SizedBox(height: AppDefaults.margin / 2),
              IconButton(
                onPressed: onDelete,
                icon: SvgPicture.asset(AppIcons.deleteOutline),
                constraints: const BoxConstraints(),
                iconSize: 14,
              ),
            ],
          )
        ],
      ),
    );
  }
}
