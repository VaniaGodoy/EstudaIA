import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/tarefa.dart';

class TarefasScreen extends StatefulWidget {
  const TarefasScreen({super.key});

  @override
  State<TarefasScreen> createState() => _TarefasScreenState();
}

class _TarefasScreenState extends State<TarefasScreen> {
  final tituloController = TextEditingController();
  final materiaController = TextEditingController();
  final dataController = TextEditingController();

  String prioridade = 'Média';

  List<Tarefa> tarefas = [];

  @override
  void initState() {
    super.initState();
    carregarTarefas();
  }

  Future<void> carregarTarefas() async {
    final lista = await DatabaseHelper.instance.listarTarefas();

    setState(() {
      tarefas = lista;
    });
  }

  Future<void> adicionarTarefa() async {
    if (tituloController.text.isEmpty) {
      return;
    }

    final nova = Tarefa(
      titulo: tituloController.text,
      materia: materiaController.text,
      data: dataController.text,
      prioridade: prioridade,
    );

    await DatabaseHelper.instance.inserirTarefa(nova);

    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Tarefa salva com sucesso!')));

    tituloController.clear();
    materiaController.clear();
    dataController.clear();

    carregarTarefas();
  }

  Future<void> concluir(int id) async {
    await DatabaseHelper.instance.concluirTarefa(id);

    carregarTarefas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tarefas',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue.shade700,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),

            child: TextField(
              controller: tituloController,
              decoration: const InputDecoration(
                labelText: 'Tarefa',
                border: OutlineInputBorder(),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),

            child: TextField(
              controller: materiaController,
              decoration: const InputDecoration(
                labelText: 'Matéria',
                border: OutlineInputBorder(),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),

            child: TextField(
              controller: dataController,
              decoration: const InputDecoration(
                labelText: 'Data',
                border: OutlineInputBorder(),
              ),
            ),
          ),

          DropdownButton<String>(
            value: prioridade,

            items: ['Baixa', 'Média', 'Alta'].map((item) {
              return DropdownMenuItem(value: item, child: Text(item));
            }).toList(),

            onChanged: (valor) {
              setState(() {
                prioridade = valor!;
              });
            },
          ),

          ElevatedButton(
            onPressed: adicionarTarefa,

            child: const Text('Adicionar'),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: tarefas.length,

              itemBuilder: (context, index) {
                final tarefa = tarefas[index];

                return ListTile(
                  leading: Icon(
                    tarefa.concluida
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                  ),

                  title: Text(
                    tarefa.titulo,

                    style: TextStyle(
                      decoration: tarefa.concluida
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),

                  subtitle: Text('${tarefa.materia} - ${tarefa.prioridade}'),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,

                    children: [
                      IconButton(
                        icon: const Icon(Icons.done),
                        onPressed: () async {
                          await DatabaseHelper.instance.concluirTarefa(
                            tarefas[index].id!,
                          );

                          if (!mounted) return;

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Tarefa concluída!')),
                          );

                          carregarTarefas();
                        },
                      ),

                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () async {
                          await DatabaseHelper.instance.excluirTarefa(
                            tarefas[index].id!,
                          );

                          if (!mounted) return;

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Tarefa removida!')),
                          );

                          carregarTarefas();
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
