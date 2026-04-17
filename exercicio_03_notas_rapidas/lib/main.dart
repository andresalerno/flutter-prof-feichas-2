import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notas Rápidas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
        useMaterial3: true,
      ),
      home: const NotasPage(),
    );
  }
}

class Nota {
  final String titulo;
  final String conteudo;
  Nota({required this.titulo, required this.conteudo});
}

class NotasPage extends StatefulWidget {
  const NotasPage({super.key});

  @override
  State<NotasPage> createState() => _NotasPageState();
}

class _NotasPageState extends State<NotasPage> {
  final List<Nota> _notas = [];
  final _tituloController = TextEditingController();
  final _conteudoController = TextEditingController();

  void _salvarNota() {
    final titulo = _tituloController.text.trim();
    if (titulo.isEmpty) return;
    setState(() {
      _notas.add(Nota(
        titulo: titulo,
        conteudo: _conteudoController.text.trim(),
      ));
      _tituloController.clear();
      _conteudoController.clear();
    });
  }

  void _verNota(Nota nota) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(nota.titulo),
        content: SingleChildScrollView(
          child: Text(
            nota.conteudo.isEmpty ? '(sem conteúdo)' : nota.conteudo,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Fechar'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _conteudoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notas Rápidas'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                TextField(
                  controller: _tituloController,
                  decoration: const InputDecoration(
                    labelText: 'Título da nota',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _conteudoController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Conteúdo',
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  onPressed: _salvarNota,
                  icon: const Icon(Icons.save),
                  label: const Text('Salvar Nota'),
                ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: _notas.isEmpty
                ? const Center(
                    child: Text('Nenhuma nota salva.',
                        style: TextStyle(color: Colors.grey)))
                : ListView.builder(
                    itemCount: _notas.length,
                    itemBuilder: (context, index) {
                      final nota = _notas[index];
                      return ListTile(
                        leading: const Icon(Icons.note),
                        title: Text(nota.titulo),
                        subtitle: Text(
                          nota.conteudo,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        onTap: () => _verNota(nota),
                        trailing: const Icon(Icons.chevron_right),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
