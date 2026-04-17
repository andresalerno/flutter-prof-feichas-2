import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catálogo de Produtos',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      home: const CatalogoProdutosPage(),
    );
  }
}

class Produto {
  final String nome;
  final String descricao;
  final double preco;

  const Produto(
      {required this.nome, required this.descricao, required this.preco});
}

class CatalogoProdutosPage extends StatefulWidget {
  const CatalogoProdutosPage({super.key});

  @override
  State<CatalogoProdutosPage> createState() => _CatalogoProdutosPageState();
}

class _CatalogoProdutosPageState extends State<CatalogoProdutosPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final Map<String, List<Produto>> _categorias = {
    'Eletrônicos': [
      Produto(
          nome: 'Smartphone',
          descricao: 'Android 14, 256GB',
          preco: 1899.99),
      Produto(
          nome: 'Notebook',
          descricao: 'Intel i7, 16GB RAM',
          preco: 4299.00),
      Produto(nome: 'Tablet', descricao: '10 polegadas, WiFi', preco: 999.90),
      Produto(
          nome: 'Fone de Ouvido',
          descricao: 'Bluetooth, com cancelamento de ruído',
          preco: 349.00),
      Produto(
          nome: 'Smartwatch',
          descricao: 'Monitor cardíaco, GPS',
          preco: 799.00),
    ],
    'Roupas': [
      Produto(
          nome: 'Camiseta',
          descricao: '100% Algodão, tamanho M',
          preco: 49.90),
      Produto(
          nome: 'Calça Jeans',
          descricao: 'Slim fit, tamanho 42',
          preco: 129.90),
      Produto(
          nome: 'Tênis',
          descricao: 'Corrida, numeração 40',
          preco: 299.90),
      Produto(
          nome: 'Jaqueta',
          descricao: 'Impermeável, tamanho G',
          preco: 189.90),
      Produto(nome: 'Boné', descricao: 'Aba reta, ajustável', preco: 59.90),
    ],
    'Livros': [
      Produto(
          nome: 'Clean Code',
          descricao: 'Robert C. Martin',
          preco: 79.90),
      Produto(
          nome: 'O Hobbit',
          descricao: 'J.R.R. Tolkien',
          preco: 45.00),
      Produto(
          nome: 'Dom Casmurro',
          descricao: 'Machado de Assis',
          preco: 29.90),
      Produto(
          nome: 'Design Patterns',
          descricao: 'Gang of Four',
          preco: 99.90),
      Produto(
          nome: 'Flutter in Action',
          descricao: 'Eric Windmill',
          preco: 89.90),
    ],
  };

  @override
  void initState() {
    super.initState();
    _tabController =
        TabController(length: _categorias.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categorias = _categorias.keys.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de Produtos'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        bottom: TabBar(
          controller: _tabController,
          tabs: categorias
              .map((c) => Tab(text: c, icon: _iconeCategoria(c)))
              .toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: categorias.map((categoria) {
          final produtos = _categorias[categoria]!;
          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: produtos.length,
            itemBuilder: (context, index) {
              final p = produtos[index];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor:
                        Theme.of(context).colorScheme.primaryContainer,
                    child: Text('${index + 1}',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  title: Text(p.nome,
                      style:
                          const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(p.descricao),
                  trailing: Text(
                    'R\$ ${p.preco.toStringAsFixed(2)}',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            },
          );
        }).toList(),
      ),
    );
  }

  Icon _iconeCategoria(String categoria) {
    switch (categoria) {
      case 'Eletrônicos':
        return const Icon(Icons.devices);
      case 'Roupas':
        return const Icon(Icons.checkroom);
      case 'Livros':
        return const Icon(Icons.menu_book);
      default:
        return const Icon(Icons.category);
    }
  }
}
