import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Configurações de Preferência',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const PreferenciasPage(),
    );
  }
}

class PreferenciasPage extends StatefulWidget {
  const PreferenciasPage({super.key});

  @override
  State<PreferenciasPage> createState() => _PreferenciasPageState();
}

class _PreferenciasPageState extends State<PreferenciasPage> {
  String _tema = 'Claro';
  String _idioma = 'Português';
  final _nomeController = TextEditingController();

  @override
  void dispose() {
    _nomeController.dispose();
    super.dispose();
  }

  Widget _secaoTitulo(String texto) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 4),
      child: Text(
        texto,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configurações de Preferência'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _secaoTitulo('Nome de Usuário'),
            TextField(
              controller: _nomeController,
              decoration: const InputDecoration(
                labelText: 'Digite seu nome de usuário',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
            _secaoTitulo('Tema'),
            ...['Claro', 'Escuro'].map((t) => RadioListTile<String>(
                  title: Text(t),
                  value: t,
                  groupValue: _tema,
                  onChanged: (v) => setState(() => _tema = v!),
                )),
            _secaoTitulo('Idioma'),
            ...['Português', 'Inglês', 'Espanhol'].map((i) =>
                RadioListTile<String>(
                  title: Text(i),
                  value: i,
                  groupValue: _idioma,
                  onChanged: (v) => setState(() => _idioma = v!),
                )),
            const Divider(height: 32),
            const Text('Seleções Atuais:',
                style:
                    TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        '👤 Usuário: ${_nomeController.text.trim().isEmpty ? "(não definido)" : _nomeController.text.trim()}'),
                    const SizedBox(height: 4),
                    Text('🎨 Tema: $_tema'),
                    const SizedBox(height: 4),
                    Text('🌐 Idioma: $_idioma'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
