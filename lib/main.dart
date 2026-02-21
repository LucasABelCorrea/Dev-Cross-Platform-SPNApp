import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Supernatural App', home: SupernaturalHome());
  }
}

class Personagem {
  final String nome;
  final String idade;
  final String foto;

  Personagem({required this.nome, required this.idade, required this.foto});
}

class SupernaturalHome extends StatefulWidget {
  const SupernaturalHome({super.key});

  @override
  State<SupernaturalHome> createState() => _SupernaturalScreenState();
}

class _SupernaturalScreenState extends State<SupernaturalHome> {
  //Lista de personagens
  final List<Personagem> personagens = [
    Personagem(nome: "Dean Winchester", idade: "40", foto: "images/dean.png"),
    Personagem(nome: "Sam Winchester", idade: "38", foto: "images/sam.png"),
    Personagem(
      nome: "Fergus MacLeod (Crowley)",
      idade: "365",
      foto: "images/crowley.png",
    ),
    Personagem(nome: "Castiel", idade: "999999", foto: "images/castiel.png"),
  ];

  Personagem personagemSelecionado = Personagem(
    nome: "nome",
    idade: "0",
    foto: "images/castiel.png",
  );

  var indice = 0;
  void trocarPersonagem() {
    setState(() {
      indice++;
      if (indice >= personagens.length) {
        indice = 0;
      }
      personagemSelecionado = personagens[indice];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/background.jpg"),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withValues(alpha: 0.6),
              BlendMode.darken,
            ),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            Image.asset(
              personagemSelecionado.foto,
              width: 350,
              height: 200,
              fit: BoxFit.cover,
            ),

            SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  personagemSelecionado.nome,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                Text(
                  " - ${personagemSelecionado.idade} anos",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),

            SizedBox(height: 24),

            //Botão
            SizedBox(
              width: 350,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  foregroundColor: Colors.black,
                  backgroundColor: Colors.grey,
                ),
                onPressed: trocarPersonagem,
                child: Text(
                  "Trocar personagem",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
