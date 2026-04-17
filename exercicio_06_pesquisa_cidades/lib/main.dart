import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pesquisa de Cidades',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.cyan),
        useMaterial3: true,
      ),
      home: const PesquisaCidadesPage(),
    );
  }
}

class PesquisaCidadesPage extends StatefulWidget {
  const PesquisaCidadesPage({super.key});

  @override
  State<PesquisaCidadesPage> createState() => _PesquisaCidadesPageState();
}

class _PesquisaCidadesPageState extends State<PesquisaCidadesPage> {
  final List<String> _cidades = [
    'São Paulo',
    'Rio de Janeiro',
    'Belo Horizonte',
    'Salvador',
    'Fortaleza',
    'Curitiba',
    'Manaus',
    'Recife',
    'Porto Alegre',
    'Belém',
    'Goiânia',
    'Florianópolis',
    'Natal',
    'Maceió',
    'Teresina',
    'Campo Grande',
    'João Pessoa',
    'Aracaju',
    'Cuiabá',
    'Macapá',
  ];

  String _cidadeSelecionada = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pesquisa de Cidades'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Autocomplete<String>(
              optionsBuilder: (textEditingValue) {
                if (textEditingValue.text.isEmpty) return const [];
                return _cidades.where((cidade) => cidade
                    .toLowerCase()
                    .contains(textEditingValue.text.toLowerCase()));
              },
              onSelected: (cidade) {
                setState(() => _cidadeSelecionada = cidade);
              },
              fieldViewBuilder:
                  (context, controller, focusNode, onSubmitted) {
                return TextField(
                  controller: controller,
                  focusNode: focusNode,
                  decoration: const InputDecoration(
                    labelText: 'Pesquisar cidade',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.search),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            if (_cidadeSelecionada.isNotEmpty)
              Card(
                color: Theme.of(context).colorScheme.primaryContainer,
                child: ListTile(
                  leading: const Icon(Icons.location_city),
                  title: const Text('Cidade selecionada:'),
                  subtitle: Text(
                    _cidadeSelecionada,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
