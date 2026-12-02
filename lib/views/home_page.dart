import 'package:flutter/material.dart';

import '../controllers/app_controllers.dart';
import 'login_page.dart';
import 'produtos_page.dart';
import 'venda_page.dart';
import 'vendas_page.dart';

class HomePage extends StatefulWidget {
  final AppControllers controllers;
  const HomePage({super.key, required this.controllers});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _indice = 0;

  void _sair() {
    Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (_) => LoginPage(controllers: widget.controllers)));
  }

  @override
  Widget build(BuildContext context) {
    final paginas = [
      ProdutosPage(controller: widget.controllers.produtos),
      VendaPage(controller: widget.controllers.vendas),
      VendasPage(controller: widget.controllers.vendas),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Controle de Estoque'),
        actions: [
          TextButton.icon(
            onPressed: _sair,
            icon: const Icon(Icons.logout),
            label: const Text('Sair'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _indice,
            onDestinationSelected: (i) => setState(() => _indice = i),
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.inventory_2_outlined),
                selectedIcon: Icon(Icons.inventory_2),
                label: Text('Estoque'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.point_of_sale_outlined),
                selectedIcon: Icon(Icons.point_of_sale),
                label: Text('Vender'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.receipt_long_outlined),
                selectedIcon: Icon(Icons.receipt_long),
                label: Text('Vendas'),
              ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(child: paginas[_indice]),
        ],
      ),
    );
  }
}
