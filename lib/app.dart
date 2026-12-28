import 'package:evaluados/ui/rutas.dart';
import 'package:evaluados/ui/theme/app_estilos.dart';
import 'package:material_ui/material_ui.dart';

/// Widget raíz de la app. Es Stateless: no guarda datos que cambien.
class SeriesApp extends StatelessWidget {
  const SeriesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Comentarios de Series',
      theme: AppEstilos.tema,
      initialRoute: Rutas.welcome,
      routes: Rutas.mapa, // nombre de ruta → pantalla
    );
  }
}
