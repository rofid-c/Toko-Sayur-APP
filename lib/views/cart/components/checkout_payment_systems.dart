import 'package:flutter/material.dart';

import '../../../core/constants/constants.dart';
import 'checkout_payment_card_tile.dart';

class PaymentSystem extends StatefulWidget {
  const PaymentSystem({super.key, required this.onPaymentMethodChanged});

  final ValueChanged<int> onPaymentMethodChanged;

  @override
  State<PaymentSystem> createState() => _PaymentSystemState();
}

class _PaymentSystemState extends State<PaymentSystem> {
  int selectedIndex = 0; // 0: DANA, 1: COD

  void _selectPayment(int index) {
    setState(() {
      selectedIndex = index;
    });
    widget.onPaymentMethodChanged(index);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDefaults.padding,
            vertical: AppDefaults.padding / 2,
          ),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Select Payment System',
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(color: Colors.black),
            ),
          ),
        ),
        SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding),
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              PaymentCardTile(
                label: 'DANA',
                icon: AppIcons.dana,
                isActive: selectedIndex == 0,
                onTap: () => _selectPayment(0),
              ),
              PaymentCardTile(
                label: 'COD',
                icon: AppIcons.cashOnDelivery,
                isActive: selectedIndex == 1,
                onTap: () => _selectPayment(1),
              ),
            ],
          ),
        )
      ],
    );
  }
}