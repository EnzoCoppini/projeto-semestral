import 'endereco.dart';
import 'produto.dart';

class Venda {
  final Produto produto;
  final int quantidade;
  final String nomeCliente;
  final String cpf;
  final DateTime nascimento;
  final String cep;
  final Endereco endereco;
  final DateTime data;

  const Venda({
    required this.produto,
    required this.quantidade,
    required this.nomeCliente,
    required this.cpf,
    required this.nascimento,
    required this.cep,
    required this.endereco,
    required this.data,
  });
}
