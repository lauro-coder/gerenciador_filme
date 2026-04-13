import 'package:flutter/material.dart';
import 'filme.dart';

class FormFilme extends StatefulWidget {
  final Filme? filme;

  FormFilme({this.filme});

  @override
  _FormFilmeState createState() => _FormFilmeState();
}

class _FormFilmeState extends State<FormFilme> {
  final nomeController = TextEditingController();
  final generoController = TextEditingController();
  final anoController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.filme != null) {
      nomeController.text = widget.filme!.nome;
      generoController.text = widget.filme!.genero;
      anoController.text = widget.filme!.ano;
    }
  }

  void salvar() {
    Navigator.pop(
      context,
      Filme(
        nome: nomeController.text,
        genero: generoController.text,
        ano: anoController.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Filme")),
      body: Column(
        children: [
          TextField(
            controller: nomeController,
            decoration: InputDecoration(labelText: 'Nome do filme'),
          ),
          TextField(
            controller: generoController,
            decoration: InputDecoration(labelText: 'Gênero'),
          ),
          TextField(
            controller: anoController,
            decoration: InputDecoration(labelText: 'Ano'),
            keyboardType: TextInputType.number,
          ),
          ElevatedButton(onPressed: salvar, child: Text("Salvar")),
        ],
      ),
    );
  }
}
