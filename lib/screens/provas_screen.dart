import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/prova.dart';

class ProvasScreen extends StatefulWidget {
  const ProvasScreen({super.key});

  @override
  State<ProvasScreen> createState() => _ProvasScreenState();
}

class _ProvasScreenState extends State<ProvasScreen> {
  final materiaController = TextEditingController();

  final dataController = TextEditingController();

  List<Prova> provas = [];

  @override
  void initState() {
    super.initState();

    carregarProvas();
  }

  Future<void> carregarProvas() async {
    final lista = await DatabaseHelper.instance.listarProvas();

    setState(() {
      provas = lista;
    });
  }

  Future<void> salvarProva() async {
    print('Botão salvar prova clicado');

    if (materiaController.text.isEmpty || dataController.text.isEmpty) {
      return;
    }

    final nova = Prova(
      materia: materiaController.text,
      data: dataController.text,
    );

    await DatabaseHelper.instance.inserirProva(nova);

    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Prova salva com sucesso!')));

    materiaController.clear();
    dataController.clear();

    carregarProvas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Lembretes de Provas',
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

          ElevatedButton(
            onPressed: salvarProva,
            child: const Text('Salvar prova'),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: ListView.builder(
              itemCount: provas.length,

              itemBuilder: (context, index) {
                final prova = provas[index];

                return ListTile(
                  leading: const Icon(Icons.event_note),

                  title: Text(prova.materia),

                  subtitle: Text(prova.data),

                  trailing: IconButton(
                    icon: const Icon(Icons.delete),

                    onPressed: () async {
                      await DatabaseHelper.instance.excluirProva(prova.id!);

                      if (!mounted) return;

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Prova removida!')),
                      );

                      carregarProvas();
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
