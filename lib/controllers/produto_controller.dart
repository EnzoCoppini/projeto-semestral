import 'package:flutter/foundation.dart';

import '../models/estoque_repository.dart';
import '../models/produto.dart';

class ProdutoController extends ChangeNotifier {
  final EstoqueRepository _repo;

  ProdutoController(this._repo) {
    _repo.addListener(notifyListeners);
  }

  List<Produto> get produtos => _repo.produtos;

  String? validarId(String? v) {
    if (v == null || v.trim().isEmpty) return 'Campo obrigatório';
    if (_repo.idExiste(v.trim())) return 'Já existe um produto com esse ID';
    return null;
  }

  String? validarQuantidadeComprada(String? v) {
    if (v == null || v.isEmpty) return 'Campo obrigatório';
    if (int.parse(v) <= 0) return 'Deve ser maior que 0';
    return null;
  }

  String? validarQuantidadeVendida(String? v, String? comprada) {
    if (v == null || v.isEmpty) return 'Campo obrigatório';
    final qtdComprada = int.tryParse(comprada ?? '') ?? 0;
    if (int.parse(v) > qtdComprada) return 'Maior que a quantidade comprada';
    return null;
  }

  void adicionar({
    required String id,
    required String nome,
    required String tipo,
    required DateTime dataCompra,
    required int quantidadeComprada,
    required int quantidadeVendida,
  }) {
    _repo.adicionarProduto(Produto(
      id: id.trim(),
      nome: nome.trim(),
      tipo: tipo.trim(),
      dataCompra: dataCompra,
      quantidadeComprada: quantidadeComprada,
      quantidadeVendida: quantidadeVendida,
    ));
  }

  void remover(Produto p) => _repo.removerProduto(p);
}
