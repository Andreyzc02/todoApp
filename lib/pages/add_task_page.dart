import 'package:flutter/material.dart';
import 'package:todo_listt_app/models/task_model.dart';

class AdicionarTarefaPagina extends StatefulWidget {
  const AdicionarTarefaPagina({super.key});

  @override
  State<AdicionarTarefaPagina> createState() => _AdicionarTarefaPaginaEstado();
}

class _AdicionarTarefaPaginaEstado extends State<AdicionarTarefaPagina> {
  final TextEditingController _controladorTexto = TextEditingController();

  void _salvarTarefa() {
    if (_controladorTexto.text.isNotEmpty) {
      Navigator.pop(context, Tarefa(titulo: _controladorTexto.text));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Adicionar Tarefa")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controladorTexto,
              decoration: const InputDecoration(
                labelText: "Título da tarefa",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _salvarTarefa,
              child: const Text("Salvar"),
            ),
          ],
        ),
      ),
    );
  }
}
