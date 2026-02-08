import 'package:flutter/material.dart';
import 'package:invernadero_app/services/esp32_service.dart';

class ProgramacionScreen extends StatefulWidget {
  const ProgramacionScreen({super.key});

  @override
  State<ProgramacionScreen> createState() => _ProgramacionScreenState();
}

class _ProgramacionScreenState extends State<ProgramacionScreen> {
  final List<RiegoProgramado> zonas = [
    RiegoProgramado(zona: 'Zona 1'),
    RiegoProgramado(zona: 'Zona 2'),
    RiegoProgramado(zona: 'Zona 3'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Programación de Riego'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: zonas.length,
        itemBuilder: (context, index) {
          return _zonaCard(zonas[index]);
        },
      ),
    );
  }

  Widget _zonaCard(RiegoProgramado zona) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            zona.zona,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),

          // Hora
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Hora inicio: ${zona.hora.format(context)}'),
              TextButton(
                onPressed: () => _seleccionarHora(zona),
                child: const Text('Editar'),
              ),
            ],
          ),

          // Duración
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Duración: ${zona.duracion} min'),
              TextButton(
                onPressed: () => _editarDuracion(zona),
                child: const Text('Editar'),
              ),
            ],
          ),

          const Divider(),

          // Habilitado
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Habilitado'),
              Switch(
  value: zona.activo,
  onChanged: (value) async {
    setState(() {
      zona.activo = value;
    });

    await Esp32Service.programarRiego(
      zona: zonas.indexOf(zona) + 1,
      hora: zona.hora,
      duracion: zona.duracion,
      activo: zona.activo,
    );
  },
),
            ],
          ),
        ],
      ),
    );
  }

  // ===================== ACCIONES =====================

  Future<void> _seleccionarHora(RiegoProgramado zona) async {
    final TimeOfDay? nuevaHora = await showTimePicker(
      context: context,
      initialTime: zona.hora,
    );

    if (nuevaHora != null) {
      setState(() {
        zona.hora = nuevaHora;
      });
    }
  }

  Future<void> _editarDuracion(RiegoProgramado zona) async {
    int tempDuracion = zona.duracion;

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Duración del riego'),
          content: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.remove),
                onPressed: () {
                  if (tempDuracion > 1) tempDuracion--;
                },
              ),
              Text('$tempDuracion min'),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () {
                  tempDuracion++;
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  zona.duracion = tempDuracion;
                });
                Navigator.pop(context);
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }
}

// ===================== MODELO =====================

class RiegoProgramado {
  final String zona;
  TimeOfDay hora;
  int duracion;
  bool activo;

  RiegoProgramado({
    required this.zona,
    this.hora = const TimeOfDay(hour: 7, minute: 0),
    this.duracion = 10,
    this.activo = true,
  });
}
