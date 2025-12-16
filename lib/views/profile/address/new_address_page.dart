import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/components/app_back_button.dart';
import '../../../core/components/app_radio.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_defaults.dart';

class NewAddressPage extends StatefulWidget {
  final Map<String, dynamic>? address;
  NewAddressPage({super.key, this.address});

  @override
  State<NewAddressPage> createState() => _NewAddressPageState();
}

class _NewAddressPageState extends State<NewAddressPage> {
  final _formKey = GlobalKey<FormState>();
  final _supabase = Supabase.instance.client;

  final _labelC = TextEditingController();
  final _fullNameC = TextEditingController();
  final _phoneNumberC = TextEditingController();
  final _addressLine1C = TextEditingController();
  final _addressLine2C = TextEditingController();
  final _cityC = TextEditingController();
  final _stateC = TextEditingController();
  final _zipCodeC = TextEditingController();

  bool _isDefault = false;
  bool _isLoading = false;

  bool get _isEditMode => widget.address != null;

  @override
  void initState() {
    super.initState();
    if (_isEditMode) {
      final addr = widget.address!;
      _labelC.text = addr['label'] ?? '';
      _fullNameC.text = addr['full_name'] ?? '';
      _phoneNumberC.text = addr['phone_number'] ?? '';
      _addressLine1C.text = addr['address_line_1'] ?? '';
      _addressLine2C.text = addr['address_line_2'] ?? '';
      _cityC.text = addr['city'] ?? '';
      _stateC.text = addr['state'] ?? '';
      _zipCodeC.text = addr['zip_code'] ?? '';
      _isDefault = addr['is_default'] ?? false;
    }
  }

  String? _validateRequired(String? value, String message) {
    if (value == null || value.trim().isEmpty) {
      return message;
    }
    return null;
  }

  Future<void> _saveAddress() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final userId = _supabase.auth.currentUser!.id;

      final addressData = {
        'user_id': userId,
        'label': _labelC.text,
        'full_name': _fullNameC.text,
        'phone_number': _phoneNumberC.text,
        'address_line_1': _addressLine1C.text,
        'address_line_2': _addressLine2C.text.isNotEmpty ? _addressLine2C.text : null,
        'city': _cityC.text,
        'state': _stateC.text,
        'zip_code': _zipCodeC.text,
        'is_default': _isDefault,
      };

      dynamic res;

      if (_isEditMode) {
        res = await _supabase
            .from('user_addresses')
            .update(addressData)
            .eq('id', widget.address!['id'])
            .select();
      } else {
        res = await _supabase
            .from('user_addresses')
            .insert(addressData)
            .select();
      }

      // 🚀 FIX: Cegah error palsu (res bisa kosong tapi BUKAN error)
      if (res is PostgrestException) {
        throw res;
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Alamat berhasil ${_isEditMode ? 'diperbarui' : 'disimpan'}'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context, true);
      }

    } on PostgrestException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal menyimpan alamat: ${e.message}'),
          backgroundColor: Colors.red,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Terjadi kesalahan: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _labelC.dispose();
    _fullNameC.dispose();
    _phoneNumberC.dispose();
    _addressLine1C.dispose();
    _addressLine2C.dispose();
    _cityC.dispose();
    _stateC.dispose();
    _zipCodeC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cardColor,
      appBar: AppBar(
        leading: const AppBackButton(),
        title: Text(_isEditMode ? 'Edit Alamat' : 'Alamat Baru'),
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.all(AppDefaults.padding),
          padding: const EdgeInsets.symmetric(
            horizontal: AppDefaults.padding,
            vertical: AppDefaults.padding * 2,
          ),
          decoration: BoxDecoration(
            color: AppColors.scaffoldBackground,
            borderRadius: AppDefaults.borderRadius,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Label Alamat (Contoh: Rumah, Kantor)"),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _labelC,
                  validator: (value) =>
                      _validateRequired(value, 'Label wajib diisi'),
                ),
                const SizedBox(height: AppDefaults.padding),

                const Text("Nama Lengkap"),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _fullNameC,
                  validator: (value) =>
                      _validateRequired(value, 'Nama Lengkap wajib diisi'),
                ),
                const SizedBox(height: AppDefaults.padding),

                const Text("Nomor Telepon"),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _phoneNumberC,
                  keyboardType: TextInputType.phone,
                  validator: (value) =>
                      _validateRequired(value, 'Nomor Telepon wajib diisi'),
                ),
                const SizedBox(height: AppDefaults.padding),

                const Text("Alamat Lengkap"),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _addressLine1C,
                  validator: (value) =>
                      _validateRequired(value, 'Alamat wajib diisi'),
                ),
                const SizedBox(height: AppDefaults.padding),

                const Text("Detail Alamat (Opsional)"),
                const SizedBox(height: 8),
                TextFormField(controller: _addressLine2C),
                const SizedBox(height: AppDefaults.padding),

                const Text("Kota/Kabupaten"),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _cityC,
                  validator: (value) =>
                      _validateRequired(value, 'Kota/Kabupaten wajib diisi'),
                ),
                const SizedBox(height: AppDefaults.padding),

                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Provinsi"),
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: _stateC,
                            validator: (value) =>
                                _validateRequired(value, 'Provinsi wajib diisi'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppDefaults.padding),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Kode Pos"),
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: _zipCodeC,
                            keyboardType: TextInputType.number,
                            validator: (value) =>
                                _validateRequired(value, 'Kode Pos wajib diisi'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: AppDefaults.padding),
                  child: GestureDetector(
                    onTap: () => setState(() => _isDefault = !_isDefault),
                    child: Row(
                      children: [
                        AppRadio(isActive: _isDefault),
                        const SizedBox(width: AppDefaults.padding),
                        const Text('Jadikan Alamat Pengiriman Utama'),
                      ],
                    ),
                  ),
                ),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _saveAddress,
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(_isEditMode
                            ? 'Perbarui Alamat'
                            : 'Simpan Alamat'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
