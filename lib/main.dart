import 'package:flutter/material.dart';
import 'lista_filmes.dart';

void main() {
  runApp(MeuApp());
}

class MeuApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gerenciador de Filmes',
      theme: ThemeData.dark(),
      home: TelaInicial(),
    );
  }
}

class TelaInicial extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Gerenciador de Filmes"),
      ),
      body: Center(
        child: ElevatedButton(
          child: Text("Entrar"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ListaFilmes()),
            );
          },
        ),
      ),
    );
  }
}
