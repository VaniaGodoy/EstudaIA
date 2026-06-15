import 'package:flutter/material.dart';

class AssistenteScreen extends StatefulWidget {
  const AssistenteScreen({super.key});

  @override
  State<AssistenteScreen> createState() => _AssistenteScreenState();
}

class _AssistenteScreenState extends State<AssistenteScreen> {
  final materiaController = TextEditingController();

  final tempoController = TextEditingController();

  String objetivo = 'Revisar conteúdo';

  String resposta = '';

  void gerarPlano() {
    String materia = materiaController.text.trim();

    String tempo = tempoController.text.trim();

    if (materia.isEmpty || tempo.isEmpty || tempo == '0') {
      setState(() {
        resposta = '''
⚠️ Preencha os campos primeiro.

Informe:
📚 Matéria
⏰ Tempo disponível

Assim posso criar seu plano de estudos.
''';
      });

      return;
    }

    String plano;

    if (objetivo == 'Prova') {
      plano =
          '''
📚 Preparação para prova:

⏰ Tempo: $tempo minutos

1️⃣ Revise os conceitos principais
2️⃣ Faça exercícios
3️⃣ Revise os erros
4️⃣ Faça um resumo final

Boa preparação! 🚀
''';
    } else if (objetivo == 'Aprender') {
      plano =
          '''
🚀 Plano de aprendizado:

📚 Matéria: $materia

⏰ Tempo disponível: $tempo minutos

1️⃣ Estude a teoria
2️⃣ Pratique com exemplos
3️⃣ Crie um pequeno projeto
4️⃣ Revise o que aprendeu

Continue evoluindo! 🤖
''';
    } else {
      plano =
          '''
📖 Plano de revisão:

📚 Matéria: $materia

⏰ Tempo disponível: $tempo minutos

1️⃣ Relembre os pontos importantes
2️⃣ Faça anotações
3️⃣ Resolva exercícios
4️⃣ Faça uma revisão rápida

Você consegue! 💙
''';
    }

    setState(() {
      resposta = plano;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Assistente IA',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue.shade700,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            TextField(
              controller: materiaController,

              decoration: const InputDecoration(
                labelText: 'Matéria',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: tempoController,

              keyboardType: TextInputType.number,

              decoration: const InputDecoration(
                labelText: 'Tempo em minutos',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            DropdownButton<String>(
              value: objetivo,

              items: ['Revisar conteúdo', 'Prova', 'Aprender'].map((item) {
                return DropdownMenuItem(value: item, child: Text(item));
              }).toList(),

              onChanged: (valor) {
                setState(() {
                  objetivo = valor!;
                });
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: gerarPlano,

              child: const Text('Gerar plano com IA'),
            ),

            const SizedBox(height: 20),

            Text(resposta, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
