import 'package:flutter/material.dart';

class Exercicio3 extends StatelessWidget {
  const Exercicio3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Entendendo Constraints")),

      body: Container(
        width: 100,  
        height: 100, 
        color: Colors.red,
        
        
        child: Center( 
          child: Container(
            width: 150, 
            height: 150,
            color: Colors.blue,
            alignment: Alignment.center,
            child: const Text(
              "TESTANDO!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}