import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Países e Capitais',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const PaisesCapitaisPage(),
    );
  }
}

class PaisCapital {
  final String pais;
  final String capital;
  const PaisCapital({required this.pais, required this.capital});
}

class PaisesCapitaisPage extends StatefulWidget {
  const PaisesCapitaisPage({super.key});

  @override
  State<PaisesCapitaisPage> createState() => _PaisesCapitaisPageState();
}

class _PaisesCapitaisPageState extends State<PaisesCapitaisPage> {
  final List<PaisCapital> _dados = const [
    PaisCapital(pais: 'Brasil', capital: 'Brasília'),
    PaisCapital(pais: 'Argentina', capital: 'Buenos Aires'),
    PaisCapital(pais: 'Alemanha', capital: 'Berlim'),
    PaisCapital(pais: 'França', capital: 'Paris'),
    PaisCapital(pais: 'Japão', capital: 'Tóquio'),
    PaisCapital(pais: 'Austrália', capital: 'Camberra'),
    PaisCapital(pais: 'Canadá', capital: 'Ottawa'),
    PaisCapital(pais: 'China', capital: 'Pequim'),
    PaisCapital(pais: 'Índia', capital: 'Nova Delhi'),
    PaisCapital(pais: 'México', capital: 'Cidade do México'),
    PaisCapital(pais: 'Portugal', capital: 'Lisboa'),
    PaisCapital(pais: 'Espanha', capital: 'Madri'),
    PaisCapital(pais: 'Itália', capital: 'Roma'),
    PaisCapital(pais: 'Reino Unido', capital: 'Londres'),
    PaisCapital(pais: 'Estados Unidos', capital: 'Washington D.C.'),
  ];

  String _capitalSelecionada = '';
  String _paisSelecionado = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Países e Capitais'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Autocomplete<PaisCapital>(
              displayStringForOption: (pc) => pc.pais,
              optionsBuilder: (textEditingValue) {
                if (textEditingValue.text.isEmpty) return const [];
                return _dados.where((pc) => pc.pais
                    .toLowerCase()
                    .contains(textEditingValue.text.toLowerCase()));
              },
              onSelected: (pc) {
                setState(() {
                  _paisSelecionado = pc.pais;
                  _capitalSelecionada = pc.capital;
                });
              },
              fieldViewBuilder:
                  (context, controller, focusNode, onSubmitted) {
                return TextField(
                  controller: controller,
                  focusNode: focusNode,
                  decoration: const InputDecoration(
                    labelText: 'Pesquisar país',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.flag),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            if (_capitalSelecionada.isNotEmpty) ...[
              Text('País: $_paisSelecionado',
                  style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 8),
              TextField(
                readOnly: true,
                controller:
                    TextEditingController(text: _capitalSelecionada),
                decoration: const InputDecoration(
                  labelText: 'Capital',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.location_city),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
