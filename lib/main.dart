import 'package:evaluados/app.dart';
import 'package:evaluados/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:material_ui/material_ui.dart';

/// `async` porque hay que ESPERAR a leer el .env y a conectar Firebase
/// antes de mostrar la primera pantalla.
Future<void> main() async {
  // Prepara Flutter antes de usar plugins (Firebase es un plugin)
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: '.env');
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.web,
  );

  runApp(const SeriesApp());
}
