import 'package:evaluados/ui/rutas.dart';
import 'package:evaluados/ui/theme/app_estilos.dart';
import 'package:material_ui/material_ui.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  // Información del desarrollador
  static const _nombre = 'Jorge Zhiña';
  static const _github = 'https://github.com/kaddistreet-cmyk/ev_dosmoviles.git';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: AppEstilos.paddingPantalla,
          child: Column(
            children: [
              const Icon(Icons.tv, size: 90, color: AppEstilos.dorado),
              const SizedBox(height: 16),
              const Text(
                'Comentarios de Series',
                textAlign: TextAlign.center,
                style: AppEstilos.tituloGrande,
              ),
              const SizedBox(height: 32),
              FilledButton.icon(
                onPressed: () => Navigator.pushNamed(context, Rutas.login),
                icon: const Icon(Icons.login),
                label: const Text('Login'),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => Navigator.pushNamed(context, Rutas.registro),
                icon: const Icon(Icons.person_add),
                label: const Text('Registro'),
              ),
              const SizedBox(height: 40),
              const Text('Desarrollado por: $_nombre'),
              const Text('GitHub: $_github'),
            ],
          ),
        ),
      ),
    );
  }
}
