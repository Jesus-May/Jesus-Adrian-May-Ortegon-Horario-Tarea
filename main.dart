import 'package:flutter/material.dart';

const days = ['Lun', 'Mar', 'Mie', 'Jue', 'Vie'];
const sampleData = [
  [
    {'subject': 'Prog. Web', 'time': '09:00-11:00', 'teacher': 'Hector Jesus Cetina'},
    {'subject': 'Ing.Soft', 'time': '17:00-19:00', 'teacher': 'Raul Alberto Acha'},
    {'subject': 'Sis. Programables', 'time': '19:00-21:00', 'teacher': 'Wilbert Francisco Mezquita'},
  ],
  [
    {'subject': 'Taller de inv.I', 'time': '10:00-12:00', 'teacher': 'Armando Cetina'},
    {'subject': 'Progr.Aplic.Mov', 'time': '14:00-17:00', 'teacher': 'Sara Nelly Moreno Cime'},
  ],
  [
    {'subject': 'Leng.Autom II', 'time': '09:00-12:00', 'teacher': 'Maria Italia Jimenez'},
    {'subject': 'Ing.Soft', 'time': '09:10-10:00', 'teacher': 'Raul Alberto Acha'},
  ],
  [
    {'subject': 'Prog Web', 'time': '09:00-11:00', 'teacher': 'Hector Jesus Cetina'},
    {'subject': 'Taller de inv.I', 'time': '11:00-13:00', 'teacher': 'Armando Cetina'},
    {'subject': 'Progr.Aplic.Mov', 'time': '14:00-16:00', 'teacher': 'Sara Nelly Moreno Cime'},
  ],
  [
    {'subject': 'Leng.Autom II', 'time': '11:00-13:00', 'teacher': 'Maria Italia Jimenez'},
    {'subject': 'Sis. Programables', 'time': '19:00-21:00', 'teacher': 'Wilbert Francisco Mezquita'},
  ],
];

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Horario Escolar',
      home: const TimetablePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TimetablePage extends StatelessWidget {
  const TimetablePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Horario Escolar')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Card(
            child: Table(
              border: TableBorder.all(color: Colors.grey.shade300),
              defaultColumnWidth: const FixedColumnWidth(120),
              children: _buildTableRows(context),
            ),
          ),
        ),
      ),
    );
  }

  List<TableRow> _buildTableRows(BuildContext context) {
    final maxClasses = sampleData.map((list) => list.length).reduce((a, b) => a > b ? a : b);
    return [
      TableRow(
        decoration: BoxDecoration(color: Colors.indigo.shade100),
        children: days
            .map((day) => Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(day, style: const TextStyle(fontWeight: FontWeight.bold)),
                ))
            .toList(),
      ),
      ...List.generate(maxClasses, (i) {
        return TableRow(
          children: List.generate(days.length, (dayIdx) {
            final classList = sampleData[dayIdx];
            if (i < classList.length) {
              final c = classList[i];
              return GestureDetector(
                onTap: () => _showClassDialog(context, days[dayIdx], c),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Text(c['subject'] ?? '', style: const TextStyle(fontWeight: FontWeight.w500)),
                      Text(c['time'] ?? '', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                ),
              );
            } else {
              return const Padding(padding: EdgeInsets.all(8.0), child: SizedBox());
            }
          }),
        );
      })
    ];
  }

  void _showClassDialog(BuildContext context, String day, Map<String, String> classData) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('$day - ${classData['subject'] ?? "Clase"}'),
        content: Text(
          '${classData['time'] != null && classData['time']!.isNotEmpty
              ? 'Horario: ${classData['time']}'
              : ''}\nDocente: ${classData['teacher'] ?? "No asignado"}'
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cerrar')),
        ],
      ),
    );
  }
}
