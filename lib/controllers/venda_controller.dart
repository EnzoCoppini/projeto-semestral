import 'package:flutter/foundation.dart';

import '../models/cep_service.dart';
import '../models/endereco.dart';
import '../models/estoque_repository.dart';
import '../models/produto.dart';
import '../models/venda.dart';
import 'validadores.dart';

class VendaController extends ChangeNotifier {
  final EstoqueRepository _repo;
  final CepService _cepService;

  VendaController(this._repo, this._cepService) {
    _repo.addListener(notifyListeners);
  }

  Endereco? endereco;
  bool buscandoCep = false;
  String? erroCep;
  String _cepEmConsulta = '';

  List<Venda> get vendas => _repo.vendas;

  List<Produto> get produtosDisponiveis =>
      _repo.produtos.where((p) => p.emEstoque > 0).toList();

  String? validarProduto(Produto? p) =>
      p == null ? 'Selecione um produto' : null;

  String? validarQuantidade(String? v, Produto? produto) {
    if (v == null || v.isEmpty) return 'Campo obrigatório';
    final q = int.parse(v);
    if (q <= 0) return 'Deve ser maior que 0';
    if (produto != null && q > produto.emEstoque) {
      return 'Só há ${produto.emEstoque} em estoque';
    }
    return null;
  }

  String? validarCpf(String? v) =>
      Validadores.cpfValido(v ?? '') ? null : 'CPF inválido';

  String? validarCep(String? v) {
    if (v == null || v.length != 9) return 'CEP incompleto';
    if (endereco == null) return 'Consulte um CEP válido';
    return null;
  }

  void aoDigitarCep(String cep) {
    if (cep.length == 9) {
      consultarCep(cep);
    } else {
      _cepEmConsulta = '';
      endereco = null;
      erroCep = null;
      buscandoCep = false;
      notifyListeners();
    }
  }

  Future<void> consultarCep(String cep) async {
    _cepEmConsulta = cep;
    buscandoCep = true;
    erroCep = null;
    endereco = null;
    notifyListeners();

    try {
      final resultado = await _cepService.buscar(cep);
      if (_cepEmConsulta != cep) return;
      endereco = resultado;
      if (resultado == null) erroCep = 'CEP não encontrado';
    } catch (_) {
      if (_cepEmConsulta != cep) return;
      erroCep = 'Não foi possível consultar o CEP. Tente novamente.';
    } finally {
      if (_cepEmConsulta == cep) {
        buscandoCep = false;
        notifyListeners();
      }
    }
  }

  void registrar({
    required Produto produto,
    required int quantidade,
    required String nomeCliente,
    required String cpf,
    required DateTime nascimento,
    required String cep,
  }) {
    _repo.adicionarVenda(Venda(
      produto: produto,
      quantidade: quantidade,
      nomeCliente: nomeCliente.trim(),
      cpf: cpf,
      nascimento: nascimento,
      cep: cep,
      endereco: endereco!,
      data: DateTime.now(),
    ));

    _cepEmConsulta = '';
    endereco = null;
    erroCep = null;
    notifyListeners();
  }
}
