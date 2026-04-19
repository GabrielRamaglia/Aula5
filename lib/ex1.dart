import 'package:flutter/material.dart';

class Exercicio1 extends StatelessWidget {
  const Exercicio1({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Exercicio 1'),
          backgroundColor: Colors.green,
        ),
// QUIS FAZER MANUALMENTE PARA TREINAR, SEM LIST!!!!!
        body: GridView.count(
          crossAxisCount: 2,
          children: [
            Container(child: Image.network("https://picsum.photos/200")),
            Container(child: Image.network("https://picsum.photos/201")),
            Container(child: Image.network("https://picsum.photos/202")),
            Container(child: Image.network("https://picsum.photos/203")),
            Container(child: Image.network("https://picsum.photos/204")),
            Container(child: Image.network("https://picsum.photos/205")),
          ],
        ),
      ),
    );
  }
}