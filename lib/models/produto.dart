class Produto {
  final String id;
  final String nome;
  final String tipo;
  final DateTime dataCompra;
  final int quantidadeComprada;
  int quantidadeVendida;

  Produto({
    required this.id,
    required this.nome,
    required this.tipo,
    required this.dataCompra,
    required this.quantidadeComprada,
    this.quantidadeVendida = 0,
  });

  int get emEstoque => quantidadeComprada - quantidadeVendida;
}
