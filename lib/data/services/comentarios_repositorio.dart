import 'package:evaluados/data/models/comentario.dart';
import 'package:evaluados/data/services/auth_service.dart';
import 'package:firebase_database/firebase_database.dart';

class ComentariosRepositorio {
  /// Referencia a la rama del usuario que inició sesión.
  DatabaseReference get _ref =>
      FirebaseDatabase.instance.ref('comentarios/${authService.uid}');

  /// push(): Firebase genera una clave única, que nunca se repite.
  /// Todavía no escribe nada en la base.
  String nuevoId() => _ref.push().key!;

  /// set(): escribe el nodo con el id del comentario como clave.
  Future<void> guardar(Comentario c) => _ref.child(c.id).set(c.toMap());
}

/// Instancia única compartida por toda la app.
final comentariosRepositorio = ComentariosRepositorio();
