import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../controllers/validadores.dart';
import '../controllers/venda_controller.dart';
import '../models/produto.dart';
import 'widgets/campo_data.dart';
import 'widgets/campo_leitura.dart';
import 'widgets/mask_formatter.dart';
import 'widgets/utils.dart';

class VendaPage extends StatefulWidget {
  final VendaController controller;
  const VendaPage({super.key, required this.controller});

  @override
  State<VendaPage> createState() => _VendaPageState();
}

class _VendaPageState extends State<VendaPage> {
  final _formKey = GlobalKey<FormState>();
  final _quantidadeCtrl = TextEditingController(text: '1');
  final _nomeCtrl = TextEditingController();
  final _cpfCtrl = TextEditingController();
  final _cepCtrl = TextEditingController();

  Produto? _produto;
  DateTime? _nascimento;

  VendaController get _c => widget.controller;

  @override
  void dispose() {
    _quantidadeCtrl.dispose();
    _nomeCtrl.dispose();
    _cpfCtrl.dispose();
    _cepCtrl.dispose();
    super.dispose();
  }

  void _registrarVenda() {
    if (!_formKey.currentState!.validate()) return;

    _c.registrar(
      produto: _produto!,
      quantidade: int.parse(_quantidadeCtrl.text),
      nomeCliente: _nomeCtrl.text,
      cpf: _cpfCtrl.text,
      nascimento: _nascimento!,
      cep: _cepCtrl.text,
    );

    _formKey.currentState!.reset();
    _quantidadeCtrl.text = '1';
    _nomeCtrl.clear();
    _cpfCtrl.clear();
    _cepCtrl.clear();
    setState(() {
      _produto = null;
      _nascimento = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Venda registrada com sucesso!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: ListenableBuilder(
        listenable: _c,
        builder: (context, _) {
          final disponiveis = _c.produtosDisponiveis;
          final end = _c.endereco;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Cadastrar venda', style: tema.textTheme.titleLarge),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Produto', style: tema.textTheme.titleMedium),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          crossAxisAlignment: WrapCrossAlignment.start,
                          children: [
                            campo(
                              DropdownButtonFormField<Produto>(
                                value: _produto,
                                isExpanded: true,
                                decoration: const InputDecoration(
                                    labelText: 'Produto',
                                    border: OutlineInputBorder()),
                                items: disponiveis
                                    .map((p) => DropdownMenuItem(
                                          value: p,
                                          child: Text(
                                              '${p.nome} (estoque: ${p.emEstoque})',
                                              overflow: TextOverflow.ellipsis),
                                        ))
                                    .toList(),
                                onChanged: (p) => setState(() => _produto = p),
                                validator: _c.validarProduto,
                              ),
                              largura: 340,
                            ),
                            campo(
                              TextFormField(
                                controller: _quantidadeCtrl,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                decoration: const InputDecoration(
                                    labelText: 'Quantidade',
                                    border: OutlineInputBorder()),
                                validator: (v) =>
                                    _c.validarQuantidade(v, _produto),
                              ),
                              largura: 160,
                            ),
                          ],
                        ),
                        if (disponiveis.isEmpty)
                          const Padding(
                            padding: EdgeInsets.only(top: 8),
                            child: Text(
                              'Nenhum produto com estoque disponível. Cadastre produtos na aba Estoque.',
                              style: TextStyle(color: Colors.orange),
                            ),
                          ),
                        const SizedBox(height: 24),
                        Text('Cliente', style: tema.textTheme.titleMedium),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          crossAxisAlignment: WrapCrossAlignment.start,
                          children: [
                            campo(TextFormField(
                              controller: _nomeCtrl,
                              decoration: const InputDecoration(
                                  labelText: 'Nome do cliente',
                                  border: OutlineInputBorder()),
                              validator: Validadores.obrigatorio,
                            )),
                            campo(TextFormField(
                              controller: _cpfCtrl,
                              keyboardType: TextInputType.number,
                              inputFormatters: [MaskFormatter('###.###.###-##')],
                              decoration: const InputDecoration(
                                  labelText: 'CPF',
                                  hintText: '000.000.000-00',
                                  border: OutlineInputBorder()),
                              validator: _c.validarCpf,
                            )),
                            campo(CampoData(
                              label: 'Data de nascimento',
                              valor: _nascimento,
                              primeira: DateTime(1900),
                              ultima: DateTime.now(),
                              onChanged: (d) => setState(() => _nascimento = d),
                            )),
                            campo(TextFormField(
                              controller: _cepCtrl,
                              keyboardType: TextInputType.number,
                              inputFormatters: [MaskFormatter('#####-###')],
                              onChanged: _c.aoDigitarCep,
                              decoration: InputDecoration(
                                labelText: 'CEP',
                                hintText: '00000-000',
                                border: const OutlineInputBorder(),
                                errorText: _c.erroCep,
                                suffixIcon: _c.buscandoCep
                                    ? const Padding(
                                        padding: EdgeInsets.all(12),
                                        child: SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                              strokeWidth: 2),
                                        ),
                                      )
                                    : const Icon(Icons.location_on_outlined),
                              ),
                              validator: _c.validarCep,
                            )),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: [
                            campo(
                                CampoLeitura(label: 'Rua', valor: end?.rua ?? ''),
                                largura: 340),
                            campo(CampoLeitura(
                                label: 'Bairro', valor: end?.bairro ?? '')),
                            campo(CampoLeitura(
                                label: 'Cidade', valor: end?.cidade ?? '')),
                            campo(
                                CampoLeitura(label: 'UF', valor: end?.uf ?? ''),
                                largura: 100),
                          ],
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          height: 48,
                          child: FilledButton.icon(
                            onPressed: _registrarVenda,
                            icon: const Icon(Icons.check),
                            label: const Text('Registrar venda'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text('Vendas realizadas', style: tema.textTheme.titleLarge),
              const SizedBox(height: 12),
              if (_c.vendas.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Nenhuma venda registrada ainda.'),
                )
              else
                Card(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: const [
                        DataColumn(label: Text('Data')),
                        DataColumn(label: Text('Produto')),
                        DataColumn(label: Text('Qtd.'), numeric: true),
                        DataColumn(label: Text('Cliente')),
                        DataColumn(label: Text('CPF')),
                        DataColumn(label: Text('Nascimento')),
                        DataColumn(label: Text('Endereço')),
                      ],
                      rows: _c.vendas
                          .map((v) => DataRow(cells: [
                                DataCell(Text(formatarData(v.data))),
                                DataCell(Text(v.produto.nome)),
                                DataCell(Text('${v.quantidade}')),
                                DataCell(Text(v.nomeCliente)),
                                DataCell(Text(v.cpf)),
                                DataCell(Text(formatarData(v.nascimento))),
                                DataCell(Text(
                                    '${v.endereco.rua}, ${v.endereco.bairro} - ${v.endereco.cidade}/${v.endereco.uf} (${v.cep})')),
                              ]))
                          .toList(),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
