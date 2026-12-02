class Validadores {
  static String? obrigatorio(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Campo obrigatório' : null;

  static bool cpfValido(String cpf) {
    final n = cpf.replaceAll(RegExp(r'\D'), '');
    if (n.length != 11) return false;
    if (RegExp(r'^(\d)\1{10}$').hasMatch(n)) return false;

    int digito(int tamanho) {
      var soma = 0;
      for (var i = 0; i < tamanho; i++) {
        soma += int.parse(n[i]) * (tamanho + 1 - i);
      }
      final resto = (soma * 10) % 11;
      return resto == 10 ? 0 : resto;
    }

    return digito(9) == int.parse(n[9]) && digito(10) == int.parse(n[10]);
  }
}
