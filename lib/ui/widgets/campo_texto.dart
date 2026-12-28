import 'package:material_ui/material_ui.dart';

class CampoTexto extends StatelessWidget {
  final TextEditingController controlador;
  final String etiqueta;
  final IconData icono;
  final bool oculto; // true para contraseñas
  final TextInputType teclado;
  final int lineas;

  const CampoTexto({
    super.key,
    required this.controlador,
    required this.etiqueta,
    required this.icono,
    this.oculto = false,
    this.teclado = TextInputType.text,
    this.lineas = 1,
  });

  String? _obligatorio(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Este campo es obligatorio' : null;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controlador,
        obscureText: oculto,
        keyboardType: teclado,
        maxLines: lineas,
        validator: _obligatorio,
        decoration: InputDecoration(
          labelText: etiqueta,
          prefixIcon: Icon(icono),
        ),
      ),
    );
  }
}
