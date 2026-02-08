import 'package:flutter/material.dart';
import '../services/esp32_service.dart';

class RiegoScreen extends StatefulWidget {
  const RiegoScreen({super.key});

  @override
  State<RiegoScreen> createState() => _RiegoScreenState();
}

class _RiegoScreenState extends State<RiegoScreen> {
  bool zona1 = false;
  bool zona2 = false;
  bool zona3 = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riego Manual'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _zonaCard(1, 'Zona 1', zona1, (v) async {
              setState(() => zona1 = v);
              await Esp32Service.setZona(1, v);
            }),
            _zonaCard(2, 'Zona 2', zona2, (v) async {
              setState(() => zona2 = v);
              await Esp32Service.setZona(2, v);
            }),
            _zonaCard(3, 'Zona 3', zona3, (v) async {
              setState(() => zona3 = v);
              await Esp32Service.setZona(3, v);
            }),
          ],
        ),
      ),
    );
  }

  Widget _zonaCard(
    int zona,
    String titulo,
    bool estado,
    Future<void> Function(bool) onChanged,
  ) {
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            titulo,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          Switch(
            value: estado,
            onChanged: (v) async {
              await onChanged(v);
            },
          ),
        ],
      ),
    );
  }
}
