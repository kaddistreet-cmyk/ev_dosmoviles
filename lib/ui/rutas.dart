import 'package:evaluados/ui/screens/comentarios_screen.dart';
import 'package:evaluados/ui/screens/login_screen.dart';
import 'package:evaluados/ui/screens/registro_screen.dart';
import 'package:evaluados/ui/screens/series_screen.dart';
import 'package:evaluados/ui/screens/welcome_screen.dart';
import 'package:material_ui/material_ui.dart';

class Rutas {
  // Nombres en constantes: el editor avisa si se escriben mal.
  static const welcome = '/';
  static const login = '/login';
  static const registro = '/registro';
  static const comentarios = '/comentarios';
  static const series = '/series';

  /// MAP: nombre de la ruta → función que construye la pantalla.
  static final Map<String, WidgetBuilder> mapa = {
    welcome: (context) => const WelcomeScreen(),
    login: (context) => const LoginScreen(),
    registro: (context) => const RegistroScreen(),
    comentarios: (context) => const ComentariosScreen(),
    series: (context) => const SeriesScreen(),
  };
}
