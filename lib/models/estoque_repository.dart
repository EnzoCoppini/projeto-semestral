import 'package:flutter/foundation.dart';

import 'produto.dart';
import 'venda.dart';

class EstoqueRepository extends ChangeNotifier {
  final List<Produto> _produtos = [];
  final List<Venda> _vendas = [];

  List<Produto> get produtos => List.unmodifiable(_produtos);
  List<Venda> get vendas => List.unmodifiable(_vendas);

  bool idExiste(String id) =>
      _produtos.any((p) => p.id.toLowerCase() == id.toLowerCase());

  void adicionarProduto(Produto p) {
    _produtos.add(p);
    notifyListeners();
  }

  void removerProduto(Produto p) {
    _produtos.remove(p);
    notifyListeners();
  }

  void adicionarVenda(Venda v) {
    v.produto.quantidadeVendida += v.quantidade;
    _vendas.insert(0, v);
    notifyListeners();
  }
}
