import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/materia.dart';

class MateriasScreen extends StatefulWidget {
  const MateriasScreen({super.key});

  @override
  State<MateriasScreen> createState() => _MateriasScreenState();
}

class _MateriasScreenState extends State<MateriasScreen> {
  final controller = TextEditingController();

  List<Materia> materias = [];

  @override
  void initState() {
    super.initState();
    carregarMaterias();
  }

  Future<void> carregarMaterias() async {
    final lista = await DatabaseHelper.instance.listarMaterias();

    setState(() {
      materias = lista;
    });
  }

  Future<void> adicionarMateria() async {
    if (controller.text.isEmpty) return;

    final novaMateria = Materia(nome: controller.text);

    await DatabaseHelper.instance.inserirMateria(novaMateria);

    controller.clear();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Matéria salva com sucesso!')));

    carregarMaterias();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Matérias',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue.shade700,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),

            child: TextField(
              controller: controller,

              decoration: const InputDecoration(
                labelText: 'Nome da matéria',
                border: OutlineInputBorder(),
              ),
            ),
          ),

          ElevatedButton(
            onPressed: adicionarMateria,

            child: const Text('Adicionar'),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: materias.length,

              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.book),

                  title: Text(materias[index].nome),

                  trailing: IconButton(
                    icon: const Icon(Icons.delete),

                    onPressed: () async {
                      await DatabaseHelper.instance.excluirMateria(
                        materias[index].id!,
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Matéria removida!')),
                      );
                      carregarMaterias();
                    },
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
