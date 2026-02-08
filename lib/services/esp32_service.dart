import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class Esp32Service {
  static const String baseUrl = 'http://192.168.1.21';

  /// ===== OBTENER ESTADO GENERAL =====
  static Future<Map<String, dynamic>> getEstado() async {
    final response = await http.get(Uri.parse('$baseUrl/status'));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Error al obtener estado del ESP32');
    }
  }

  /// ===== CONTROL ZONAS MANUAL =====
  static Future<void> setZona(int zona, bool estado) async {
    final url = Uri.parse(
      '$baseUrl/control?z$zona=${estado ? 1 : 0}',
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Error al controlar zona $zona');
    }
  }

  /// ===== CONTROL AUTOMÁTICO =====
  static Future<void> setAuto(bool estado) async {
    final url = Uri.parse(
      '$baseUrl/control?auto=${estado ? 1 : 0}',
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Error al cambiar modo automático');
    }
  }
  //Programacion
static Future<void> programarRiego({
  required int zona,
  required TimeOfDay hora,
  required int duracion,
  required bool activo,
}) async {
  final horaStr =
      '${hora.hour.toString().padLeft(2, '0')}:${hora.minute.toString().padLeft(2, '0')}';

  final url = Uri.parse(
    '$baseUrl/programar'
    '?zona=$zona'
    '&hora=$horaStr'
    '&duracion=$duracion'
    '&activo=${activo ? 1 : 0}',
  );

  final response = await http.get(url);

  if (response.statusCode != 200) {
    throw Exception('Error al programar riego');
  }
}
}

