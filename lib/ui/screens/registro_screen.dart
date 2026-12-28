import 'package:evaluados/data/services/auth_service.dart';
import 'package:evaluados/ui/rutas.dart';
import 'package:evaluados/ui/theme/app_estilos.dart';
import 'package:evaluados/ui/widgets/alerta.dart';
import 'package:evaluados/ui/widgets/boton_principal.dart';
import 'package:evaluados/ui/widgets/campo_texto.dart';
import 'package:material_ui/material_ui.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final _formKey = GlobalKey<FormState>();
  final _correo = TextEditingController();
  final _clave = TextEditingController();
  bool _enviando = false;

  @override
  void dispose() {
    _correo.dispose();
    _clave.dispose();
    super.dispose();
  }

  /// Valida, crea la cuenta en Firebase y avisa el resultado.
  Future<void> _registrar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _enviando = true);
    final error = await authService.registrar(_correo.text, _clave.text);
    if (!mounted) return; // la pantalla pudo cerrarse mientras esperaba
    setState(() => _enviando = false);

    if (error != null) {
      await mostrarAlerta(context,
          titulo: 'Error de registro', mensaje: error);
      return;
    }
    await mostrarAlerta(context,
        titulo: 'Registro exitoso', mensaje: 'Ahora inicie sesión.');
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, Rutas.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: AppEstilos.paddingPantalla,
          children: [
            CampoTexto(
              controlador: _correo,
              etiqueta: 'Correo',
              icono: Icons.email,
              teclado: TextInputType.emailAddress,
            ),
            CampoTexto(
              controlador: _clave,
              etiqueta: 'Contraseña',
              icono: Icons.lock,
              oculto: true,
            ),
            BotonPrincipal(
              texto: 'Registrarme',
              icono: Icons.person_add,
              cargando: _enviando,
              alPresionar: _registrar,
            ),
          ],
        ),
      ),
    );
  }
}
