import 'package:flutter/services.dart';

/// Use '#' para dígitos. Ex.: '###.###.###-##'
class MaskFormatter extends TextInputFormatter {
  final String mask;
  MaskFormatter(this.mask);

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final digitos = newValue.text.replaceAll(RegExp(r'\D'), '');
    final buffer = StringBuffer();
    var d = 0;
    for (var i = 0; i < mask.length && d < digitos.length; i++) {
      if (mask[i] == '#') {
        buffer.write(digitos[d++]);
      } else {
        buffer.write(mask[i]);
      }
    }
    final texto = buffer.toString();
    return TextEditingValue(
      text: texto,
      selection: TextSelection.collapsed(offset: texto.length),
    );
  }
}
