import 'package:flutter/material.dart';

import 'utils.dart';

class CampoData extends StatelessWidget {
  final String label;
  final DateTime? valor;
  final ValueChanged<DateTime> onChanged;
  final DateTime primeira;
  final DateTime ultima;

  const CampoData({
    super.key,
    required this.label,
    required this.valor,
    required this.onChanged,
    required this.primeira,
    required this.ultima,
  });

  @override
  Widget build(BuildContext context) {
    return FormField<DateTime>(
      key: ValueKey(valor),
      initialValue: valor,
      validator: (v) => v == null ? 'Selecione a data' : null,
      builder: (state) {
        return InkWell(
          onTap: () async {
            final escolhida = await showDatePicker(
              context: context,
              initialDate: valor ?? ultima,
              firstDate: primeira,
              lastDate: ultima,
            );
            if (escolhida != null) onChanged(escolhida);
          },
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: label,
              border: const OutlineInputBorder(),
              suffixIcon: const Icon(Icons.calendar_today),
              errorText: state.errorText,
            ),
            child: Text(valor == null ? 'Selecione' : formatarData(valor!)),
          ),
        );
      },
    );
  }
}
