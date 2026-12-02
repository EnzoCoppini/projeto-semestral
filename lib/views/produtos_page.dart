import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../controllers/produto_controller.dart';
import '../controllers/validadores.dart';
import 'widgets/campo_data.dart';
import 'widgets/utils.dart';

class ProdutosPage extends StatefulWidget {
  final ProdutoController controller;
  const ProdutosPage({super.key, required this.controller});

  @override
  State<ProdutosPage> createState() => _ProdutosPageState();
}

class _ProdutosPageState extends State<ProdutosPage> {
  final _formKey = GlobalKey<FormState>();
  final _idCtrl = TextEditingController();
  final _nomeCtrl = TextEditingController();
  final _tipoCtrl = TextEditingController();
  final _compradaCtrl = TextEditingController();
  final _vendidaCtrl = TextEditingController(text: '0');
  DateTime? _dataCompra;

  ProdutoController get _c => widget.controller;

  @override
  void dispose() {
    _idCtrl.dispose();
    _nomeCtrl.dispose();
    _tipoCtrl.dispose();
    _compradaCtrl.dispose();
    _vendidaCtrl.dispose();
    super.dispose();
  }

  void _salvar() {
    if (!_formKey.currentState!.validate()) return;

    _c.adicionar(
      id: _idCtrl.text,
      nome: _nomeCtrl.text,
      tipo: _tipoCtrl.text,
      dataCompra: _dataCompra!,
      quantidadeComprada: int.parse(_compradaCtrl.text),
      quantidadeVendida: int.parse(_vendidaCtrl.text),
    );

    _formKey.currentState!.reset();
    _idCtrl.clear();
    _nomeCtrl.clear();
    _tipoCtrl.clear();
    _compradaCtrl.clear();
    _vendidaCtrl.text = '0';
    setState(() => _dataCompra = null);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Produto adicionado ao estoque!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Adicionar produto', style: tema.textTheme.titleLarge),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  crossAxisAlignment: WrapCrossAlignment.start,
                  children: [
                    campo(TextFormField(
                      controller: _idCtrl,
                      decoration: const InputDecoration(
                          labelText: 'ID', border: OutlineInputBorder()),
                      validator: _c.validarId,
                    )),
                    campo(TextFormField(
                      controller: _nomeCtrl,
                      decoration: const InputDecoration(
                          labelText: 'Nome do produto',
                          border: OutlineInputBorder()),
                      validator: Validadores.obrigatorio,
                    )),
                    campo(TextFormField(
                      controller: _tipoCtrl,
                      decoration: const InputDecoration(
                          labelText: 'Tipo do produto',
                          border: OutlineInputBorder()),
                      validator: Validadores.obrigatorio,
                    )),
                    campo(CampoData(
                      label: 'Dia da compra',
                      valor: _dataCompra,
                      primeira: DateTime(2000),
                      ultima: DateTime.now(),
                      onChanged: (d) => setState(() => _dataCompra = d),
                    )),
                    campo(TextFormField(
                      controller: _compradaCtrl,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: const InputDecoration(
                          labelText: 'Quantidade comprada (estoque inicial)',
                          border: OutlineInputBorder()),
                      validator: _c.validarQuantidadeComprada,
                    )),
                    campo(TextFormField(
                      controller: _vendidaCtrl,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: const InputDecoration(
                          labelText: 'Quantidade vendida até o momento',
                          border: OutlineInputBorder()),
                      validator: (v) =>
                          _c.validarQuantidadeVendida(v, _compradaCtrl.text),
                    )),
                    SizedBox(
                      height: 56,
                      child: FilledButton.icon(
                        onPressed: _salvar,
                        icon: const Icon(Icons.add),
                        label: const Text('Adicionar'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text('Produtos em estoque', style: tema.textTheme.titleLarge),
          const SizedBox(height: 12),
          ListenableBuilder(
            listenable: _c,
            builder: (context, _) {
              if (_c.produtos.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Nenhum produto cadastrado ainda.'),
                );
              }
              return Card(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text('ID')),
                      DataColumn(label: Text('Nome')),
                      DataColumn(label: Text('Tipo')),
                      DataColumn(label: Text('Data da compra')),
                      DataColumn(label: Text('Comprada'), numeric: true),
                      DataColumn(label: Text('Vendida'), numeric: true),
                      DataColumn(label: Text('Em estoque'), numeric: true),
                      DataColumn(label: Text('')),
                    ],
                    rows: _c.produtos.map((p) {
                      return DataRow(cells: [
                        DataCell(Text(p.id)),
                        DataCell(Text(p.nome)),
                        DataCell(Text(p.tipo)),
                        DataCell(Text(formatarData(p.dataCompra))),
                        DataCell(Text('${p.quantidadeComprada}')),
                        DataCell(Text('${p.quantidadeVendida}')),
                        DataCell(Text(
                          '${p.emEstoque}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: p.emEstoque == 0
                                ? Colors.red
                                : Colors.green[700],
                          ),
                        )),
                        DataCell(IconButton(
                          tooltip: 'Remover',
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => _c.remover(p),
                        )),
                      ]);
                    }).toList(),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
