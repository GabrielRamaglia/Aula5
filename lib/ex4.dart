import 'package:flutter/material.dart';

class Exercicio4 extends StatefulWidget {
  const Exercicio4({super.key});

  @override
  State<Exercicio4> createState() => _Exercicio4State();
}

class _Exercicio4State extends State<Exercicio4> {
  final _nome = TextEditingController();
  final _fone = TextEditingController();
  final _nasc = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bora de dados")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Campo Nome
            Row(
              children: [
                const Icon(Icons.person),
                const SizedBox(width: 10),
                Expanded(child: TextFormField(controller: _nome, decoration: const InputDecoration(labelText: "Nome"))),
              ],
            ),
            Row(
              children: [
                const Icon(Icons.phone),
                const SizedBox(width: 10),
                Expanded(child: TextFormField(controller: _fone, decoration: const InputDecoration(labelText: "Celular"))),
              ],
            ),
            // Campo Nascimento
            Row(
              children: [
                const Icon(Icons.calendar_today),
                const SizedBox(width: 10),
                Expanded(child: TextFormField(controller: _nasc, decoration: const InputDecoration(labelText: "CPF"))),
              ],
            ),
            const SizedBox(height: 30),
            // Botão Submit
            ElevatedButton(
              onPressed: () {
                final texto = "Nome: ${_nome.text}, Tel: ${_fone.text}, Dob: ${_nasc.text}";
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(texto)),
                );
              },
              child: const Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}