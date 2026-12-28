import 'package:evaluados/data/services/auth_service.dart';
import 'package:evaluados/ui/rutas.dart';
import 'package:evaluados/ui/theme/app_estilos.dart';
import 'package:evaluados/ui/widgets/alerta.dart';
import 'package:evaluados/ui/widgets/boton_principal.dart';
import 'package:evaluados/ui/widgets/campo_texto.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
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

  /// Valida, inicia sesión en Firebase y entra a Comentarios.
  Future<void> _entrar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _enviando = true);
    final error = await authService.iniciarSesion(_correo.text, _clave.text);
    if (!mounted) return; // la pantalla pudo cerrarse mientras esperaba
    setState(() => _enviando = false);

    if (error != null) {
      await mostrarAlerta(context,
          titulo: 'Error de inicio de sesión', mensaje: error);
      return;
    }
    Navigator.pushReplacementNamed(context, Rutas.comentarios);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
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
              texto: 'Entrar',
              icono: Icons.login,
              cargando: _enviando,
              alPresionar: _entrar,
            ),
          ],
        ),
      ),
    );
  }
}
