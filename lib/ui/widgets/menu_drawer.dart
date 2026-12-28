import 'package:evaluados/ui/rutas.dart';
import 'package:evaluados/ui/theme/app_estilos.dart';
import 'package:material_ui/material_ui.dart';

class MenuDrawer extends StatelessWidget {
  const MenuDrawer({super.key});

  /// Cierra el Drawer y reemplaza la pantalla actual por la elegida.
  void _ir(BuildContext context, String ruta) {
    Navigator.pop(context);
    Navigator.pushReplacementNamed(context, ruta);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: AppEstilos.marca),
            child: Text(
              'Comentarios de Series',
              style: TextStyle(color: Colors.white, fontSize: 22),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.comment),
            title: const Text('Comentarios'),
            onTap: () => _ir(context, Rutas.comentarios),
          ),
          ListTile(
            leading: const Icon(Icons.tv),
            title: const Text('Lista de series'),
            onTap: () => _ir(context, Rutas.series),
          ),
        ],
      ),
    );
  }
}
