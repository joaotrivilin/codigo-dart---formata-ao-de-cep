import 'dart:convert';
import 'dart:io';

import 'endereco.dart';

class ConsultaCep {
  static Future<Endereco> fetchCep(String cep) async {
    final client = HttpClient();

    try {
      final request = await client.getUrl(
        Uri.parse('https://viacep.com.br/ws/$cep/json/'),
      );

      final response = await request.close();

      final body = await response.transform(utf8.decoder).join();

      final data = jsonDecode(body);

      if (data['erro'] == true) {
        throw Exception('CEP não encontrado');
      }

      return Endereco.fromJson(data);
    } finally {
      client.close();
    }
  }
}