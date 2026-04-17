import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lista de Compras',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const ListaComprasPage(),
    );
  }
}

class ItemCompra {
  String nome;
  bool comprado;
  ItemCompra({required this.nome, this.comprado = false});
}

class ListaComprasPage extends StatefulWidget {
  const ListaComprasPage({super.key});

  @override
  State<ListaComprasPage> createState() => _ListaComprasPageState();
}

class _ListaComprasPageState extends State<ListaComprasPage> {
  final List<ItemCompra> _itens = [];
  final TextEditingController _controller = TextEditingController();

  void _adicionarItem() {
    final texto = _controller.text.trim();
    if (texto.isEmpty) return;
    setState(() {
      _itens.add(ItemCompra(nome: texto));
      _controller.clear();
    });
  }

  void _removerItem(int index) {
    setState(() {
      _itens.removeAt(index);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Compras'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Novo item',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _adicionarItem(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: _adicionarItem,
                  icon: const Icon(Icons.add),
                  label: const Text('Adicionar'),
                ),
              ],
            ),
          ),
          Expanded(
            child: _itens.isEmpty
                ? const Center(
                    child: Text('Nenhum item na lista.',
                        style: TextStyle(color: Colors.grey)))
                : ListView.builder(
                    itemCount: _itens.length,
                    itemBuilder: (context, index) {
                      final item = _itens[index];
                      return ListTile(
                        leading: Checkbox(
                          value: item.comprado,
                          onChanged: (value) {
                            setState(() => item.comprado = value ?? false);
                          },
                        ),
                        title: Text(
                          item.nome,
                          style: TextStyle(
                            decoration: item.comprado
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            color:
                                item.comprado ? Colors.grey : Colors.black,
                          ),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _removerItem(index),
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
