import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class _KzPhoneFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    var digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.startsWith('7') || digits.startsWith('8')) {
      digits = digits.substring(1);
    }
    if (digits.length > 10) digits = digits.substring(0, 10);

    final buf = StringBuffer('+7 ');
    if (digits.isNotEmpty) buf.write('(${digits.substring(0, digits.length.clamp(0, 3))}');
    if (digits.length >= 3) buf.write(') ');
    if (digits.length > 3) buf.write(digits.substring(3, digits.length.clamp(3, 6)));
    if (digits.length > 6) buf.write(' ${digits.substring(6, digits.length.clamp(6, 8))}');
    if (digits.length > 8) buf.write(' ${digits.substring(8, digits.length.clamp(8, 10))}');

    return TextEditingValue(
      text: buf.toString(),
      selection: TextSelection.collapsed(offset: buf.length),
    );
  }
}

class PhoneField extends StatelessWidget {
  final TextEditingController controller;
  final String? errorText;
  final ValueChanged<String>? onChanged;

  const PhoneField({
    super.key,
    required this.controller,
    this.errorText,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.phone,
      inputFormatters: [_KzPhoneFormatter()],
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: 'Телефон',
        hintText: '+7 (___) ___ __ __',
        errorText: errorText,
        prefixIcon: const Icon(Icons.phone_outlined),
      ),
    );
  }
}
