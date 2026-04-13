import 'package:flutter/material.dart';
import 'filme.dart';
import 'form_filme.dart';

class DetalheFilme extends StatelessWidget {
  final Filme filme;
  final Function(Filme) onEditar;
  final VoidCallback onExcluir;

  DetalheFilme({
    required this.filme,
    required this.onEditar,
    required this.onExcluir,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detalhes")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text(filme.nome),
            Text(filme.genero),
            Text(filme.ano),
            ElevatedButton(
              child: Text("Editar"),
              onPressed: () async {
                final editado = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FormFilme(filme: filme),
                  ),
                );

                if (editado != null) {
                  onEditar(editado);
                  Navigator.pop(context);
                }
              },
            ),
            ElevatedButton(
              child: Text("Excluir"),
              onPressed: () {
                onExcluir();
                Navigator.pop(context);
              },
            )
          ],
        ),
      ),
    );
  }
}
