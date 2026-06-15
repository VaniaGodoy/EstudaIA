import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/tarefa.dart';

class ProgressoScreen extends StatefulWidget {
  const ProgressoScreen({super.key});

  @override
  State<ProgressoScreen> createState() => _ProgressoScreenState();
}

class _ProgressoScreenState extends State<ProgressoScreen> {
  List<Tarefa> tarefas = [];

  @override
  void initState() {
    super.initState();

    carregar();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    carregar();
  }

  Future<void> carregar() async {
    final lista = await DatabaseHelper.instance.listarTarefas();

    if (!mounted) return;

    setState(() {
      tarefas = lista;
    });
  }

  @override
  Widget build(BuildContext context) {
    int total = tarefas.length;

    int concluidas = tarefas.where((t) => t.concluida).length;

    double progresso = total == 0 ? 0 : concluidas / total;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Meu Progresso',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue.shade700,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            Card(
              elevation: 5,

              color: Colors.blue.shade50,

              child: ListTile(
                leading: const Icon(Icons.assignment, size: 40),

                title: const Text('Tarefas cadastradas'),

                subtitle: Text('$total tarefas'),
              ),
            ),

            Card(
              elevation: 5,

              color: Colors.blue.shade50,

              child: ListTile(
                leading: const Icon(Icons.check_circle, size: 40),

                title: const Text('Concluídas'),

                subtitle: Text('$concluidas tarefas'),
              ),
            ),

            const SizedBox(height: 30),

            Text(
              '${(progresso * 100).toInt()}%',

              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            LinearProgressIndicator(value: progresso, minHeight: 15),

            const SizedBox(height: 20),

            Text(
              total == 0 ? 'Comece seus estudos 🚀' : 'Continue evoluindo! 💙',

              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
