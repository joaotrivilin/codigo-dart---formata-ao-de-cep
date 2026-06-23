import 'dart:io';

String removerMascaraCEP(String cepFormatado) {
  return cepFormatado.replaceAll(RegExp(r'[^0-9]'), '');
}

bool validarCEP(String cep) {
  return RegExp(r'^\d{8}$').hasMatch(cep);
}

String aplicarMascaraCEP(String cep) {
  return '${cep.substring(0, 5)}-${cep.substring(5)}';
}

void main() {
  stdout.write('Digite o CEP: ');
  String? cepDigitado = stdin.readLineSync();

  if (cepDigitado == null || cepDigitado.isEmpty) {
    print('Erro: CEP não informado.');
    return;
  }

  String cepLimpo = removerMascaraCEP(cepDigitado);

  if (!validarCEP(cepLimpo)) {
    print('Erro: CEP inválido! Deve conter exatamente 8 dígitos.');
    return;
  }

  String cepFormatado = aplicarMascaraCEP(cepLimpo);

  print('\nCEP Formatado: $cepFormatado');
  print('CEP para Consulta: $cepLimpo');
}