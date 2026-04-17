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
      title: 'Agendamento de Eventos',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const AgendamentoPage(),
    );
  }
}

class Evento {
  final DateTime data;
  final String nome;
  final String hora;

  Evento({required this.data, required this.nome, required this.hora});
}

class AgendamentoPage extends StatefulWidget {
  const AgendamentoPage({super.key});

  @override
  State<AgendamentoPage> createState() => _AgendamentoPageState();
}

class _AgendamentoPageState extends State<AgendamentoPage> {
  DateTime _diaSelecionado = DateTime.now();
  final List<Evento> _eventos = [];
  final _nomeController = TextEditingController();
  final _horaController = TextEditingController();

  List<Evento> get _eventosDoDia => _eventos
      .where((e) => isSameDay(e.data, _diaSelecionado))
      .toList();

  void _adicionarEvento() {
    final nome = _nomeController.text.trim();
    if (nome.isEmpty) return;
    setState(() {
      _eventos.add(Evento(
        data: _diaSelecionado,
        nome: nome,
        hora: _horaController.text.trim(),
      ));
      _nomeController.clear();
      _horaController.clear();
    });
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _horaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agendamento de Eventos'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          TableCalendar(
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            focusedDay: _diaSelecionado,
            selectedDayPredicate: (day) => isSameDay(day, _diaSelecionado),
            onDaySelected: (selected, focused) {
              setState(() => _diaSelecionado = selected);
            },
            calendarFormat: CalendarFormat.month,
            eventLoader: (day) =>
                _eventos.where((e) => isSameDay(e.data, day)).toList(),
            headerStyle: const HeaderStyle(formatButtonVisible: false),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: TextField(
                    controller: _nomeController,
                    decoration: const InputDecoration(
                      labelText: 'Nome do evento',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: _horaController,
                    decoration: const InputDecoration(
                      labelText: 'Hora (ex: 14:00)',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _adicionarEvento,
                  child: const Text('Add'),
                ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: _eventosDoDia.isEmpty
                ? const Center(
                    child: Text('Nenhum evento neste dia.',
                        style: TextStyle(color: Colors.grey)))
                : ListView.builder(
                    itemCount: _eventosDoDia.length,
                    itemBuilder: (context, index) {
                      final e = _eventosDoDia[index];
                      return ListTile(
                        leading: const Icon(Icons.event),
                        title: Text(e.nome),
                        trailing: e.hora.isNotEmpty
                            ? Chip(label: Text(e.hora))
                            : null,
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
