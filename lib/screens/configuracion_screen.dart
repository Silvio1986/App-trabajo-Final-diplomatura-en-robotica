import 'package:flutter/material.dart';

class ConfiguracionScreen extends StatefulWidget {
  const ConfiguracionScreen({super.key});

  @override
  State<ConfiguracionScreen> createState() => _ConfiguracionScreenState();
}

class _ConfiguracionScreenState extends State<ConfiguracionScreen> {
  bool modoAutomatico = true;
  bool mostrarLogs = false;
  String ipController = '192.168.0.50';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configuración'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _ipCard(),
          const SizedBox(height: 16),
          _switchTile(
            'Modo automático',
            'Permite que el sistema riegue según programación',
            modoAutomatico,
            (v) => setState(() => modoAutomatico = v),
          ),
          _switchTile(
            'Mostrar logs',
            'Información técnica para pruebas',
            mostrarLogs,
            (v) => setState(() => mostrarLogs = v),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            icon: const Icon(Icons.restore),
            label: const Text('Restablecer configuración'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
            ),
            onPressed: () {
              // más adelante
            },
          ),
        ],
      ),
    );
  }

  Widget _ipCard() {
    return Container(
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
          const Text(
            'IP del controlador',
            style: TextStyle(fontWeight: FontWeight.w500),
          ),
          TextField(
            decoration: const InputDecoration(
              hintText: '192.168.0.50',
            ),
            controller: TextEditingController(text: ipController),
            onChanged: (value) => ipController = value,
          ),
        ],
      ),
    );
  }

  Widget _switchTile(
    String titulo,
    String subtitulo,
    bool valor,
    Function(bool) onChanged,
  ) {
    return SwitchListTile(
      title: Text(titulo),
      subtitle: Text(subtitulo),
      value: valor,
      onChanged: onChanged,
    );
  }
}
