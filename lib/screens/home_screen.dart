import 'dart:async';
import 'package:flutter/material.dart';
import 'package:invernadero_app/services/esp32_service.dart';
import 'package:invernadero_app/screens/estadisticas_screen.dart';
import 'riego_manual_screen.dart';
import 'programacion_screen.dart';
import 'configuracion_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool zona1 = false;
  bool zona2 = false;
  bool zona3 = false;
  bool bomba = false;
  bool ventilador = false;

  Map<String, dynamic>? estado;
  bool cargando = true;

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    cargarEstado();

    //  Actualización automática cada 3 segundos
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      cargarEstado();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> cargarEstado() async {
    try {
      final data = await Esp32Service.getEstado();
      if (!mounted) return;

      setState(() {
        estado = data;
        zona1 = data['z1'] == 1;
        zona2 = data['z2'] == 1;
        zona3 = data['z3'] == 1;
        bomba = data['bomba'] == 1;
        ventilador = data['ventilador'] == 1;
        cargando = false;
      });
    } catch (e) {
      debugPrint('Error ESP32: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (cargando) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF7F2F8),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(height: 20),
              _buildMainButtons(context),
              const SizedBox(height: 24),
              _buildHumedadCard(),
              const SizedBox(height: 16),
              _buildTemperaturaCard(),
              const SizedBox(height: 16),
              _buildEstadosCard(),
            ],
          ),
        ),
      ),
    );
  }

  // ================= HEADER =================

  Widget _buildHeader() {
    return const Text(
      'Invernadero Inteligente',
      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
    );
  }

  // ================= BOTONES =================

  Widget _buildMainButtons(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      children: [
        _menuButton(
          icon: Icons.water_drop,
          label: 'Riego\nManual',
          onTap: () => _goTo(context, const RiegoScreen()),
        ),
        _menuButton(
          icon: Icons.schedule,
          label: 'Programación',
          onTap: () => _goTo(context, const ProgramacionScreen()),
        ),
        _menuButton(
          icon: Icons.sensors,
          label: 'Estadisticas',
          onTap: () => _goTo(context, EstadisticasScreen()),
        ),
        _menuButton(
          icon: Icons.settings,
          label: 'Configuración',
          onTap: () => _goTo(context, const ConfiguracionScreen()),
        ),
      ],
    );
  }

  Widget _menuButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(28),
      onTap: onTap,
      child: Container(
        decoration: _cardDecoration(),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.deepPurple),
            const SizedBox(height: 12),
            Text(label, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  void _goTo(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  // ================= CARDS =================

  Widget _buildHumedadCard() {
    return _infoCard(
      title: 'Humedad',
      icon: Icons.water_drop,
      children: [
        _ZoneValue('Z1', '${estado!['h1']} %'),
        _ZoneValue('Z2', '${estado!['h2']} %'),
        _ZoneValue('Z3', '${estado!['h3']} %'),
      ],
    );
  }

  Widget _buildTemperaturaCard() {
    return _infoCard(
      title: 'Temperatura',
      icon: Icons.thermostat,
      children: [
        _ZoneValue('Z1', '${estado!['t1']} °C'),
        _ZoneValue('Z2', '${estado!['t2']} °C'),
        _ZoneValue('Z3', '${estado!['t3']} °C'),
      ],
    );
  }

  Widget _buildEstadosCard() {
    return _infoCard(
      title: 'Estados',
      icon: Icons.power,
      children: [
        _EstadoValue('Z1', zona1),
        _EstadoValue('Z2', zona2),
        _EstadoValue('Z3', zona3),
        _EstadoValue('Bomba', bomba),
        _EstadoValue('Vent', ventilador),
      ],
    );
  }

  Widget _infoCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon),
              const SizedBox(width: 8),
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: children,
          ),
        ],
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: const [
        BoxShadow(color: Colors.black12, blurRadius: 6),
      ],
    );
  }
}

// ================= COMPONENTES =================

class _ZoneValue extends StatelessWidget {
  final String label;
  final String value;

  const _ZoneValue(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        Text(value),
      ],
    );
  }
}

class _EstadoValue extends StatelessWidget {
  final String label;
  final bool estado;

  const _EstadoValue(this.label, this.estado);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        Icon(
          Icons.circle,
          size: 14,
          color: estado ? Colors.green : Colors.red,
        ),
        const SizedBox(height: 4),
        Text(estado ? 'ON' : 'OFF'),
      ],
    );
  }
}
