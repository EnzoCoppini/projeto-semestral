import 'dart:convert';

import 'package:http/http.dart' as http;

import 'endereco.dart';

class CepService {
  /// Retorna o endereço, ou null se o CEP não existir (API ViaCEP).
  Future<Endereco?> buscar(String cep) async {
    final numeros = cep.replaceAll(RegExp(r'\D'), '');
    final resposta = await http
        .get(Uri.parse('https://viacep.com.br/ws/$numeros/json/'))
        .timeout(const Duration(seconds: 10));

    if (resposta.statusCode != 200) {
      throw Exception('Erro ao consultar o CEP (${resposta.statusCode})');
    }

    final json = jsonDecode(resposta.body) as Map<String, dynamic>;
    if (json['erro'] == true) return null;

    return Endereco(
      rua: (json['logradouro'] ?? '') as String,
      bairro: (json['bairro'] ?? '') as String,
      cidade: (json['localidade'] ?? '') as String,
      uf: (json['uf'] ?? '') as String,
    );
  }
}
