import 'package:flutter/material.dart';

class CampoLeitura extends StatelessWidget {
  final String label;
  final String valor;

  const CampoLeitura({super.key, required this.label, required this.valor});

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        filled: true,
      ),
      child: Text(valor.isEmpty ? ' ' : valor),
    );
  }
}
