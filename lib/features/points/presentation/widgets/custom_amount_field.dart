import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/price_calculator.dart';

class CustomAmountField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<int?> onChanged;

  const CustomAmountField({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final amount = int.tryParse(controller.text);
    final price = amount != null ? PriceCalculator.calculatePrice(amount) : null;
    final outOfRange = amount != null &&
        (amount < AppConstants.customAmountMin ||
            amount > AppConstants.customAmountMax);

    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onChanged: (v) => onChanged(int.tryParse(v)),
      decoration: InputDecoration(
        labelText: 'Балл саны',
        hintText: '${AppConstants.customAmountMin}–${AppConstants.customAmountMax}',
        suffixText: price != null ? '= $price ₸' : null,
        errorText: outOfRange
            ? '${AppConstants.customAmountMin}–${AppConstants.customAmountMax} аралығында болу керек'
            : null,
      ),
    );
  }
}
