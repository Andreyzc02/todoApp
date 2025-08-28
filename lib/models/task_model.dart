class Tarefa {
  String titulo;
  bool concluida;

  Tarefa({required this.titulo, this.concluida = false});

  Map<String, dynamic> paraMapa() {
    return {'titulo': titulo, 'concluida': concluida};
  }

  factory Tarefa.deMapa(Map<String, dynamic> mapa) {
    return Tarefa(titulo: mapa['titulo'], concluida: mapa['concluida']);
  }
}
