import 'package:material_ui/material_ui.dart';

/// Devuelve un Future: termina cuando el usuario cierra la alerta.
Future<void> mostrarAlerta(
  BuildContext context, {
  required String titulo,
  required String mensaje,
}) {
  return showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(titulo),
      content: SingleChildScrollView(child: Text(mensaje)),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Aceptar'),
        ),
      ],
    ),
  );
}
