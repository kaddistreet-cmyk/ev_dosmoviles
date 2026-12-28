import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class DefaultFirebaseOptions {
  /// Opciones para Chrome (app Web de Firebase).
  static FirebaseOptions get web => FirebaseOptions(
        apiKey: _leer('FIREBASE_WEB_API_KEY'),
        appId: _leer('FIREBASE_WEB_APP_ID'),
        authDomain: _leer('FIREBASE_WEB_AUTH_DOMAIN'),
        messagingSenderId: _leer('FIREBASE_MESSAGING_SENDER_ID'),
        projectId: _leer('FIREBASE_PROJECT_ID'),
        databaseURL: _leer('FIREBASE_DATABASE_URL'),
      );

  /// Lee UNA variable del .env. Si falta o quedó vacía, avisa cuál es.
  static String _leer(String nombre) {
    final valor = dotenv.env[nombre];
    if (valor == null || valor.isEmpty) {
      throw Exception('Falta $nombre en el archivo .env');
    }
    return valor;
  }
}
