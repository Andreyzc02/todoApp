import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/task_model.dart';
import 'pages/add_task_page.dart';

void main() {
  runApp(const AplicativoListaTarefas());
}

class AplicativoListaTarefas extends StatelessWidget {
  const AplicativoListaTarefas({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lista de Tarefas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ListaTarefasPagina(),
    );
  }
}

class ListaTarefasPagina extends StatefulWidget {
  const ListaTarefasPagina({super.key});

  @override
  State<ListaTarefasPagina> createState() => _ListaTarefasPaginaEstado();
}

class _ListaTarefasPaginaEstado extends State<ListaTarefasPagina> {
  List<Tarefa> tarefas = [];

  @override
  void initState() {
    super.initState();
    _carregarTarefas();
  }

  Future<void> _carregarTarefas() async {
    final preferencias = await SharedPreferences.getInstance();
    final String? tarefasJson = preferencias.getString('tarefas');
    if (tarefasJson != null) {
      final List listaDecodificada = jsonDecode(tarefasJson);
      setState(() {
        tarefas = listaDecodificada.map((t) => Tarefa.deMapa(t)).toList();
      });
    }
  }

  Future<void> _salvarTarefas() async {
    final preferencias = await SharedPreferences.getInstance();
    final String tarefasJson = jsonEncode(
      tarefas.map((t) => t.paraMapa()).toList(),
    );
    await preferencias.setString('tarefas', tarefasJson);
  }

  void _adicionarTarefa(Tarefa tarefa) {
    setState(() {
      tarefas.add(tarefa);
    });
    _salvarTarefas();
  }

  void _alternarConclusao(int indice) {
    setState(() {
      tarefas[indice].concluida = !tarefas[indice].concluida;
    });
    _salvarTarefas();
  }

  void _removerTarefa(int indice) {
    setState(() {
      tarefas.removeAt(indice);
    });
    _salvarTarefas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Lista de Tarefas (${tarefas.where((t) => t.concluida).length}/${tarefas.length})",
        ),
      ),
      body: ListView.builder(
        itemCount: tarefas.length,
        itemBuilder: (context, indice) {
          final tarefa = tarefas[indice];
          return ListTile(
            leading: Checkbox(
              value: tarefa.concluida,
              onChanged: (_) => _alternarConclusao(indice),
            ),
            title: Text(
              tarefa.titulo,
              style: TextStyle(
                decoration: tarefa.concluida
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
              ),
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => _removerTarefa(indice),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () async {
          final Tarefa? novaTarefa = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AdicionarTarefaPagina()),
          );
          if (novaTarefa != null) _adicionarTarefa(novaTarefa);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
