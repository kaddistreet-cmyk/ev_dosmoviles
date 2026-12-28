import 'package:material_ui/material_ui.dart';

class AppEstilos {
  static const Color marca = Color(0xFF14213D);
  static const Color dorado = Color(0xFFC9982B);

  static const EdgeInsets paddingPantalla = EdgeInsets.all(24);
  static const TextStyle tituloGrande =
      TextStyle(fontSize: 26, fontWeight: FontWeight.bold);

  static ThemeData get tema {
    final colores = ColorScheme.fromSeed(seedColor: marca, secondary: dorado);
    return ThemeData(
      colorScheme: colores,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: colores.primaryContainer,
        foregroundColor: colores.onPrimaryContainer,
      ),
      // Todos los TextFormField (CampoTexto) toman este borde
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
