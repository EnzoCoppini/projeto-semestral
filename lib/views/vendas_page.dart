import 'package:flutter/material.dart';

import '../controllers/venda_controller.dart';
import 'widgets/utils.dart';

class VendasPage extends StatelessWidget {
  final VendaController controller;
  const VendasPage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final vendas = controller.vendas;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Vendas', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              if (vendas.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(32),
                    child: Center(
                      child: Text('Nenhuma venda registrada ainda.'),
                    ),
                  ),
                )
              else
                Card(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: const [
                        DataColumn(label: Text('ID do produto')),
                        DataColumn(label: Text('Nome do produto')),
                        DataColumn(label: Text('Nome do cliente')),
                        DataColumn(label: Text('ID do cliente')),
                        DataColumn(label: Text('Data de compra')),
                      ],
                      rows: vendas
                          .map(
                            (v) => DataRow(
                              cells: [
                                DataCell(Text(v.produto.id)),
                                DataCell(Text(v.produto.nome)),
                                DataCell(Text(v.nomeCliente)),
                                DataCell(Text(v.cpf)),
                                DataCell(Text(formatarData(v.data))),
                              ],
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
