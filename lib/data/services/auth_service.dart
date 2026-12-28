import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Identificador único del usuario: separa sus datos en la base.
  String? get uid => _auth.currentUser?.uid;

  /// Crea la cuenta. Devuelve null si salió bien, o un mensaje de error.
  Future<String?> registrar(String correo, String clave) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: correo.trim(),
        password: clave,
      );
      return null;
    } on FirebaseAuthException catch (e) {
      return _mensaje(e.code);
    }
  }

  /// Inicia sesión. Devuelve null si salió bien, o un mensaje de error.
  Future<String?> iniciarSesion(String correo, String clave) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: correo.trim(),
        password: clave,
      );
      return null;
    } on FirebaseAuthException catch (e) {
      return _mensaje(e.code);
    }
  }

  /// Traduce los códigos de error de Firebase a mensajes para el usuario.
  String _mensaje(String codigo) {
    switch (codigo) {
      case 'email-already-in-use':
        return 'Ese correo ya está registrado';
      case 'invalid-email':
        return 'El correo no es válido';
      case 'weak-password':
        return 'La contraseña debe tener al menos 6 caracteres';
      case 'invalid-credential':
      case 'wrong-password':
      case 'user-not-found':
        return 'Correo o contraseña incorrectos';
      case 'too-many-requests':
        return 'Demasiados intentos. Espere un momento';
      case 'network-request-failed':
        return 'Sin conexión a internet';
      default:
        return 'Error de autenticación ($codigo)';
    }
  }
}

/// Instancia única compartida por toda la app.
final authService = AuthService();
