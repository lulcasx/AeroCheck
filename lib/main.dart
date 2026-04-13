import 'package:flutter/material.dart';

import 'frota.dart';
import 'mapa.dart';
import 'tarefa.dart';
import 'perfil.dart';

// Método principal que roda o app
void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Inicio(),
  ));
}

class Inicio extends StatefulWidget {
  @override
  _InicioState createState() => _InicioState();
}

class _InicioState extends State<Inicio> {

  int _indiceAtual = 0;

  // Lista conectando as classes que estão nos outros arquivos
  final List<Widget> _telas = [
    TelaFrota(),
    TelaMapa(),
    TelaTarefa(),
    TelaPerfil()
  ];

  // Método para alterar o índice quando um ícone for tocado
  void onTabTapped(int index) {
    setState(() {
      _indiceAtual = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("AeroCheck - MRO"),
        backgroundColor: Colors.orange[800], // Cor base do app
      ),
      // O corpo da tela puxa a classe correspondente da lista lá de cima
      body: _telas[_indiceAtual],

      // O menu de navegação inferior
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceAtual,
        unselectedItemColor: Colors.grey,
        selectedItemColor: Colors.orange[800],
        type: BottomNavigationBarType.fixed, // Necessário quando tem mais de 3 itens
        onTap: onTabTapped,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.flight), label: "Frota"),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: "Mapa"),
          BottomNavigationBarItem(icon: Icon(Icons.checklist), label: "Tarefa"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Perfil"),
        ],
      ),
    );
  }
}