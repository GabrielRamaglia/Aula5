import 'package:flutter/material.dart';

void main() => runApp(const Exercicio6());

class Exercicio6 extends StatelessWidget {
  const Exercicio6({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: ListaTarefasPage(),
    );
  }
}

class ListaTarefasPage extends StatefulWidget {
  const ListaTarefasPage({super.key});

  @override
  State<ListaTarefasPage> createState() => _ListaTarefasPageState();
}

class _ListaTarefasPageState extends State<ListaTarefasPage> {
  // Dados básicos para a lista
  final List<String> tarefas = ["Tarefa 1", "Tarefa 2", "Tarefa 3", "Tarefa 4"];
  final List<bool> selecionados = [false, false, false, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("App de Notas de Tarefas")),
      
      body: ListView.builder(
        itemCount: tarefas.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8.0),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: selecionados[index],
                        onChanged: (bool? value) {
                          setState(() {
                            selecionados[index] = value!;
                          });
                        },
                      ),
                      Text(tarefas[index]),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {}, 
                    child: const Text("Editar"),
                  ),
                ],
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text("Aviso"),
              content: const Text("Você está no App de Notas de Tarefas"),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("OK"),
                ),
              ],
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}