import 'package:flutter/material.dart';

import '../../../core/components/title_and_action_button.dart';
import 'checkout_address_card.dart';

class AddressSelector extends StatefulWidget {
  const AddressSelector({super.key});

  @override
  State<AddressSelector> createState() => _AddressSelectorState();
}

class _AddressSelectorState extends State<AddressSelector> {
  int selectedIndex = 0; // 0 = Home, 1 = Office

  void _selectAddress(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TitleAndActionButton(
          title: 'Select Delivery Address',
          actionLabel: 'Add New',
          onTap: () {
            // Aksi untuk tambah alamat baru
          },
          isHeadline: false,
        ),
        AddressCard(
          label: 'Home Address',
          phoneNumber: '(309) 071-9396-939',
          address: '1749 Custom Road, Chhatak',
          isActive: selectedIndex == 0,
          onTap: () => _selectAddress(0),
        ),
        AddressCard(
          label: 'Office Address',
          phoneNumber: '(309) 071-9396-939',
          address: '1749 Custom Road, Chhatak',
          isActive: selectedIndex == 1,
          onTap: () => _selectAddress(1),
        ),
      ],
    );
  }
}
