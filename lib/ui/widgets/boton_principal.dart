import 'package:material_ui/material_ui.dart';

class BotonPrincipal extends StatelessWidget {
  final String texto;
  final IconData icono;
  final bool cargando;
  final VoidCallback alPresionar;

  const BotonPrincipal({
    super.key,
    required this.texto,
    required this.icono,
    required this.alPresionar,
    this.cargando = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, // ocupa todo el ancho disponible
      height: 50,
      child: FilledButton.icon(
        onPressed: cargando ? null : alPresionar, // null = desactivado
        icon: Icon(icono),
        label: Text(cargando ? 'Espere…' : texto),
      ),
    );
  }
}
