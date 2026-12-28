import 'dart:convert'; // jsonDecode
import 'package:evaluados/data/models/serie.dart';
import 'package:http/http.dart' as http; // `as http` evita choques de nombres

class ApiService {
  static const _url = 'https://jritsqmet.github.io/web-api/series.json';

  /// Pide las series a la API y las convierte en objetos Serie.
  Future<List<Serie>> obtenerSeries() async {
    final respuesta = await http.get(Uri.parse(_url));

    // 200 = OK. Cualquier otro código es un problema del servidor.
    if (respuesta.statusCode != 200) {
      throw Exception('La API respondió con error ${respuesta.statusCode}');
    }

    // body es TEXTO. jsonDecode lo convierte en Map; la lista está en `series`.
    final datos = jsonDecode(respuesta.body) as Map<String, dynamic>;
    final series = datos['series'] as List<dynamic>;
    return series
        .map((e) => Serie.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}

/// Instancia única compartida por toda la app.
final apiService = ApiService();
