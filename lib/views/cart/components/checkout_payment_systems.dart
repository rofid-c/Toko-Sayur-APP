import 'package:flutter/material.dart';

import '../../../core/constants/constants.dart';
import 'checkout_payment_card_tile.dart';

class PaymentSystem extends StatefulWidget {
  const PaymentSystem({super.key});

  @override
  State<PaymentSystem> createState() => _PaymentSystemState();
}

class _PaymentSystemState extends State<PaymentSystem> {
  int selectedIndex = 0; // 0: MasterCard, 1: PayPal, 2: COD

  void _selectPayment(int index) {
    setState(() {
      selectedIndex = index;
    });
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
                label: 'Master Card',
                icon: AppIcons.masterCard,
                isActive: selectedIndex == 0,
                onTap: () => _selectPayment(0),
              ),
              PaymentCardTile(
                label: 'Paypal',
                icon: AppIcons.paypal,
                isActive: selectedIndex == 1,
                onTap: () => _selectPayment(1),
              ),
              PaymentCardTile(
                label: 'Cash On Delivery',
                icon: AppIcons.cashOnDelivery,
                isActive: selectedIndex == 2,
                onTap: () => _selectPayment(2),
              ),
            ],
          ),
        )
      ],
    );
  }
}
