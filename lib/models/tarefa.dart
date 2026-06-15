class Tarefa {
  final int? id;
  final String titulo;
  final String materia;
  final String data;
  final String prioridade;
  final bool concluida;

  Tarefa({
    this.id,
    required this.titulo,
    required this.materia,
    required this.data,
    required this.prioridade,
    this.concluida = false,
  });


  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titulo': titulo,
      'materia': materia,
      'data': data,
      'prioridade': prioridade,
      'concluida': concluida ? 1 : 0,
    };
  }


  factory Tarefa.fromMap(Map<String, dynamic> map) {
    return Tarefa(
      id: map['id'],
      titulo: map['titulo'],
      materia: map['materia'],
      data: map['data'],
      prioridade: map['prioridade'],
      concluida: map['concluida'] == 1,
    );
  }
}