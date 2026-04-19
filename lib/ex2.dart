import 'package:flutter/material.dart';

class Exercicio2 extends StatelessWidget {
  const Exercicio2({super.key});

  @override
  Widget build(BuildContext context) {
    final orientacao = MediaQuery.of(context).orientation;
    final bool isPortrait = orientacao == Orientation.portrait;
    
    final List<String> skills = ["Dart", "JavaScript", "PHP", "C++"];

   
    Widget listaSkills = ListView.separated(
      itemCount: skills.length,
      separatorBuilder: (context, index) => const Divider(color: Colors.white),
      itemBuilder: (context, index) => ListTile(
        title: Text(
          skills[index],
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );

    return Scaffold(
      backgroundColor: Colors.black, 
      appBar: AppBar(
        title: const Text('Exercicio 2', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.grey[900],
        centerTitle: true,
      ),
      body: isPortrait 
        ? Column(
            children: [
              const SizedBox(height: 40),
              const Text("Cheetah Coding", style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _botaoBranco("BUTTON 1"),
                  _botaoBranco("BUTTON 2"),
                ],
              ),
              const SizedBox(height: 20),
              const Divider(color: Colors.white, thickness: 2),
              Expanded(child: listaSkills),
            ],
          )
        : Row( 
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Cheetah Coding", style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 20),
                    _botaoBranco("BUTTON 1"),
                    const SizedBox(height: 10),
                    _botaoBranco("BUTTON 2"),
                  ],
                ),
              ),
              const VerticalDivider(color: Colors.white, thickness: 1),
              Expanded(child: listaSkills),
            ],
          ),
    );
  }

  
  Widget _botaoBranco(String texto) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
      ),
      child: Text(texto),
    );
  }
}