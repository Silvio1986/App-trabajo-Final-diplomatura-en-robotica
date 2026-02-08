import 'package:flutter/material.dart';

class EstadisticasScreen extends StatefulWidget {
  const EstadisticasScreen({super.key});

  @override
  State<EstadisticasScreen> createState() => _EstadisticasScreenState();
}

class _EstadisticasScreenState extends State<EstadisticasScreen> {
  String zonaSeleccionada = 'Todas';
  String variableSeleccionada = 'Temperatura';

  final List<String> zonas = [
    'Todas',
    'Zona 1',
    'Zona 2',
    'Zona 3',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Estadísticas Ambientales'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ───────────────── Header
            const Text(
              'Últimas 24 horas',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 16),

            // ───────────────── Controles
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: zonaSeleccionada,
                    decoration: const InputDecoration(
                      labelText: 'Zona',
                      border: OutlineInputBorder(),
                    ),
                    items: zonas
                        .map(
                          (z) => DropdownMenuItem(
                            value: z,
                            child: Text(z),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        zonaSeleccionada = value!;
                      });
                    },
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: ToggleButtons(
                    isSelected: [
                      variableSeleccionada == 'Temperatura',
                      variableSeleccionada == 'Humedad',
                    ],
                    onPressed: (index) {
                      setState(() {
                        variableSeleccionada =
                            index == 0 ? 'Temperatura' : 'Humedad';
                      });
                    },
                    borderRadius: BorderRadius.circular(8),
                    children: const [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text('T°'),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text('H°'),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // ───────────────── Gráfico (placeholder)
            Container(
              height: 220,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  '📈 Gráfico aquí',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ───────────────── Resumen
            Text(
              zonaSeleccionada == 'Todas'
                  ? 'Resumen por zonas'
                  : 'Resumen $zonaSeleccionada',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: zonaSeleccionada == 'Todas'
                  ? _buildResumenTodas()
                  : _buildResumenZona(),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────── Resumen por una zona
  Widget _buildResumenZona() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDato('Actual', '22.4'),
            _buildDato('Mínimo', '20.1'),
            _buildDato('Máximo', '24.3'),
            _buildDato('Promedio', '22.6'),
          ],
        ),
      ),
    );
  }

  // ───────────────── Resumen todas las zonas
  Widget _buildResumenTodas() {
    return Column(
      children: [
        _buildCardZona('Zona 1'),
        _buildCardZona('Zona 2'),
        _buildCardZona('Zona 3'),
      ],
    );
  }

  Widget _buildCardZona(String zona) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              zona,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            _buildDato('Actual', '22.0'),
            _buildDato('Mín', '19.8'),
            _buildDato('Máx', '24.1'),
            _buildDato('Prom', '22.2'),
          ],
        ),
      ),
    );
  }

  Widget _buildDato(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            variableSeleccionada == 'Temperatura'
                ? '$value °C'
                : '$value %',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
