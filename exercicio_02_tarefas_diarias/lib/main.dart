import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tarefas Diárias',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const TarefasPage(),
    );
  }
}

enum Prioridade { baixa, media, alta }

class Tarefa {
  String nome;
  String descricao;
  bool concluida;
  Prioridade prioridade;

  Tarefa({
    required this.nome,
    required this.descricao,
    this.concluida = false,
    this.prioridade = Prioridade.media,
  });
}

class TarefasPage extends StatefulWidget {
  const TarefasPage({super.key});

  @override
  State<TarefasPage> createState() => _TarefasPageState();
}

class _TarefasPageState extends State<TarefasPage> {
  final List<Tarefa> _tarefas = [];
  final _nomeController = TextEditingController();
  final _descController = TextEditingController();
  Prioridade _prioridade = Prioridade.media;

  Color _corPrioridade(Prioridade p) {
    switch (p) {
      case Prioridade.alta:
        return Colors.red;
      case Prioridade.media:
        return Colors.orange;
      case Prioridade.baixa:
        return Colors.green;
    }
  }

  String _labelPrioridade(Prioridade p) {
    switch (p) {
      case Prioridade.alta:
        return 'Alta';
      case Prioridade.media:
        return 'Média';
      case Prioridade.baixa:
        return 'Baixa';
    }
  }

  void _adicionarTarefa() {
    final nome = _nomeController.text.trim();
    if (nome.isEmpty) return;
    setState(() {
      _tarefas.add(Tarefa(
        nome: nome,
        descricao: _descController.text.trim(),
        prioridade: _prioridade,
      ));
      _nomeController.clear();
      _descController.clear();
      _prioridade = Prioridade.media;
    });
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastro de Tarefas Diárias'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _nomeController,
                  decoration: const InputDecoration(
                    labelText: 'Nome da tarefa',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _descController,
                  decoration: const InputDecoration(
                    labelText: 'Descrição',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                const Text('Prioridade:',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Row(
                  children: Prioridade.values.map((p) {
                    return Expanded(
                      child: RadioListTile<Prioridade>(
                        title: Text(_labelPrioridade(p)),
                        value: p,
                        groupValue: _prioridade,
                        onChanged: (v) =>
                            setState(() => _prioridade = v!),
                        dense: true,
                      ),
                    );
                  }).toList(),
                ),
                ElevatedButton.icon(
                  onPressed: _adicionarTarefa,
                  icon: const Icon(Icons.add),
                  label: const Text('Adicionar Tarefa'),
                ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: _tarefas.isEmpty
                ? const Center(
                    child: Text('Nenhuma tarefa cadastrada.',
                        style: TextStyle(color: Colors.grey)))
                : ListView.builder(
                    itemCount: _tarefas.length,
                    itemBuilder: (context, index) {
                      final t = _tarefas[index];
                      return ListTile(
                        leading: Checkbox(
                          value: t.concluida,
                          onChanged: (v) =>
                              setState(() => t.concluida = v ?? false),
                        ),
                        title: Text(
                          t.nome,
                          style: TextStyle(
                            decoration: t.concluida
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        subtitle: t.descricao.isNotEmpty
                            ? Text(t.descricao)
                            : null,
                        trailing: Chip(
                          label: Text(_labelPrioridade(t.prioridade),
                              style: const TextStyle(color: Colors.white)),
                          backgroundColor: _corPrioridade(t.prioridade),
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
