import 'dart:convert';

import '../../core/config/ruta.dart';
import '../../core/services/api_service.dart';

class imparteService {
  static Future<String> registrar(Map<String, dynamic> data) async {
    final r = await ApiService.post("${Ruta.baseUrl}impartes/", data);
    final res = json.decode(r.body);
    return res["respuesta"];
  }

  static Future<String> editar(Map<String, dynamic> data) async {
    final r = await ApiService.post("${Ruta.baseUrl}impartes/", data);
    final res = json.decode(r.body);
    return res["respuesta"];
  }

  static Future<String> eliminar(int id) async {
    final r = await ApiService.delete("${Ruta.baseUrl}impartes/$id");
    final res = json.decode(r.body);
    return res["respuesta"];
  }
}
