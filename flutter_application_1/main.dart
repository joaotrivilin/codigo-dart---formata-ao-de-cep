import 'package:flutter/material.dart';

import 'consulta_cep.dart';
import 'endereco.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Consulta CEP',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController cepController = TextEditingController();

  Endereco? endereco;
  String mensagem = '';

  Future<void> consultarCep() async {
    try {
      final resultado = await ConsultaCep.fetchCep(
        cepController.text,
      );

      setState(() {
        endereco = resultado;
        mensagem = '';
      });
    } catch (e) {
      setState(() {
        endereco = null;
        mensagem = 'CEP não encontrado.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Consulta CEP'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: cepController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Digite o CEP',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: consultarCep,
              child: const Text('Consultar'),
            ),
            const SizedBox(height: 20),

            if (mensagem.isNotEmpty)
              Text(
                mensagem,
                style: const TextStyle(color: Colors.red),
              ),

            if (endereco != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text('CEP: ${endereco!.cep}'),
                      Text('Logradouro: ${endereco!.logradouro}'),
                      Text('Bairro: ${endereco!.bairro}'),
                      Text('Cidade: ${endereco!.localidade}'),
                      Text('UF: ${endereco!.uf}'),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}