import 'package:flutter/material.dart';
import 'filme.dart';
import 'form_filme.dart';
import 'detalhe_filme.dart';

class ListaFilmes extends StatefulWidget {
  @override
  _ListaFilmesState createState() => _ListaFilmesState();
}

class _ListaFilmesState extends State<ListaFilmes> {
  List<Filme> filmes = [];

  void adicionarFilme(Filme filme) {
    setState(() {
      filmes.add(filme);
    });
  }

  void editarFilme(int index, Filme filme) {
    setState(() {
      filmes[index] = filme;
    });
  }

  void excluirFilme(int index) {
    setState(() {
      filmes.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Lista de Filmes"),
      ),
      body: ListView.builder(
        itemCount: filmes.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(filmes[index].nome),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetalheFilme(
                    filme: filmes[index],
                    onEditar: (f) => editarFilme(index, f),
                    onExcluir: () => excluirFilme(index),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {
          final novo = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => FormFilme()),
          );

          if (novo != null) adicionarFilme(novo);
        },
      ),
    );
  }
}
