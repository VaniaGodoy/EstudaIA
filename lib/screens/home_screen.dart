import 'package:flutter/material.dart';
import 'materias_screen.dart';
import 'tarefas_screen.dart';
import 'assistente_screen.dart';
import 'progresso_screen.dart';
import 'provas_screen.dart';
import '../database/database_helper.dart';
import '../models/prova.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Prova> provasProximas = [];

  @override
  void initState() {
    super.initState();
    verificarProvas();
  }

  Future<void> verificarProvas() async {
    final provas = await DatabaseHelper.instance.listarProvas();

    final hoje = DateTime.now();

    final proximas = provas.where((prova) {
      DateTime data;

      if (prova.data.contains('/')) {
        final partes = prova.data.split('/');

        data = DateTime(
          DateTime.now().year,
          int.parse(partes[1]),
          int.parse(partes[0]),
        );
      } else {
        data = DateTime.parse(prova.data);
      }

      final diferenca = data.difference(hoje).inDays;

      return diferenca <= 3 && diferenca >= 0;
    }).toList();

    setState(() {
      provasProximas = proximas;
      if (!mounted) return;

      setState(() {
        provasProximas = proximas;
      });
    });
  }

  Widget menuCard({
    required BuildContext context,
    required String titulo,
    required IconData icone,
    required Widget tela,
  }) {
    return Card(
      elevation: 5,

      color: Colors.blue.shade50,

      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

      child: ListTile(
        leading: Icon(icone, size: 35, color: Colors.blue.shade700),

        title: Text(
          titulo,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),

        trailing: const Icon(Icons.arrow_forward_ios),

        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => tela)).then(
            (_) {
              verificarProvas();
            },
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'EstudaIA',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),

        centerTitle: true,

        backgroundColor: Colors.blue.shade700,

        elevation: 0,
      ),

      body: Column(
        children: [
          const SizedBox(height: 40),

          Text(
            'Organize seus estudos\ncom inteligência',

            textAlign: TextAlign.center,

            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade800,
            ),
          ),

          const SizedBox(height: 30),

          Card(
            elevation: 5,

            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

            color: Colors.blue.shade50,

            child: const ListTile(
              leading: Icon(Icons.dashboard, size: 40),

              title: Text(
                'Seu painel de estudos',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              subtitle: Text(
                'Organize matérias, tarefas e provas em um só lugar.',
              ),
            ),
          ),

          if (provasProximas.isNotEmpty)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

              child: Card(
                elevation: 5,

                color: Colors.blue.shade50,

                child: ListTile(
                  leading: Icon(
                    Icons.notifications_active,
                    color: Colors.blue.shade700,
                    size: 35,
                  ),

                  title: const Text(
                    'Prova próxima!',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  subtitle: Text(
                    'Você tem ${provasProximas.length} prova(s) próxima(s).',
                  ),
                ),
              ),
            ),

          menuCard(
            context: context,
            titulo: 'Matérias',
            icone: Icons.menu_book,
            tela: const MateriasScreen(),
          ),

          menuCard(
            context: context,
            titulo: 'Tarefas',
            icone: Icons.assignment,
            tela: const TarefasScreen(),
          ),

          menuCard(
            context: context,
            titulo: 'Assistente IA',
            icone: Icons.smart_toy,
            tela: const AssistenteScreen(),
          ),

          menuCard(
            context: context,
            titulo: 'Meu Progresso',
            icone: Icons.bar_chart,
            tela: const ProgressoScreen(),
          ),

          menuCard(
            context: context,
            titulo: 'Lembretes de Prova',
            icone: Icons.event_note,
            tela: const ProvasScreen(),
          ),
        ],
      ),
    );
  }
}
