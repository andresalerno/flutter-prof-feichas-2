import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Diário Pessoal',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
        useMaterial3: true,
      ),
      home: const DiarioPessoalPage(),
    );
  }
}

class DiarioPessoalPage extends StatefulWidget {
  const DiarioPessoalPage({super.key});

  @override
  State<DiarioPessoalPage> createState() => _DiarioPessoalPageState();
}

class _DiarioPessoalPageState extends State<DiarioPessoalPage> {
  DateTime _diaSelecionado = DateTime.now();
  final Map<DateTime, String> _entradas = {};
  late TextEditingController _entradaController;

  DateTime _normalize(DateTime d) => DateTime(d.year, d.month, d.day);

  @override
  void initState() {
    super.initState();
    _entradaController = TextEditingController();
  }

  @override
  void dispose() {
    _entradaController.dispose();
    super.dispose();
  }

  void _onDiaSelected(DateTime selected, DateTime focused) {
    final normalizado = _normalize(selected);
    setState(() {
      _diaSelecionado = normalizado;
      _entradaController.text = _entradas[normalizado] ?? '';
    });
  }

  void _salvarEntrada() {
    final texto = _entradaController.text.trim();
    final key = _normalize(_diaSelecionado);
    setState(() {
      if (texto.isEmpty) {
        _entradas.remove(key);
      } else {
        _entradas[key] = texto;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(texto.isEmpty
            ? 'Entrada removida.'
            : 'Entrada salva para ${_diaSelecionado.day}/${_diaSelecionado.month}/${_diaSelecionado.year}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final temEntrada =
        _entradas.containsKey(_normalize(_diaSelecionado));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Diário Pessoal'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          TableCalendar(
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            focusedDay: _diaSelecionado,
            selectedDayPredicate: (day) =>
                isSameDay(_normalize(day), _diaSelecionado),
            onDaySelected: _onDiaSelected,
            calendarFormat: CalendarFormat.month,
            headerStyle: const HeaderStyle(formatButtonVisible: false),
            calendarBuilders: CalendarBuilders(
              markerBuilder: (context, day, events) {
                if (_entradas.containsKey(_normalize(day))) {
                  return Positioned(
                    bottom: 1,
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                  );
                }
                return null;
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Entrada para ${_diaSelecionado.day}/${_diaSelecionado.month}/${_diaSelecionado.year}:',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                if (temEntrada)
                  const Chip(
                    label: Text('✓ Possui entrada'),
                    backgroundColor: Color(0xFFE8F5E9),
                  ),
                const SizedBox(height: 8),
                TextField(
                  controller: _entradaController,
                  maxLines: 5,
                  decoration: const InputDecoration(
                    hintText: 'Escreva sua entrada do diário aqui...',
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  onPressed: _salvarEntrada,
                  icon: const Icon(Icons.save),
                  label: const Text('Salvar Entrada'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
