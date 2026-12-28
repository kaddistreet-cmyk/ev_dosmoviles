import 'package:evaluados/data/models/comentario.dart';
import 'package:evaluados/data/models/serie.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Serie.fromJson lee un elemento de la API', () {
    final s = Serie.fromJson({
      'titulo': 'Friends',
      'anio': 1994,
      'descripcion': 'Seis amigos en Nueva York.',
      'info': {'url': 'u', 'trailer': 't', 'imagen': 'i'},
      'metadata': {'temporadas': 10, 'creador': 'David Crane'},
    });
    expect(s.titulo, 'Friends');
    expect(s.imagen, 'i');
    expect(s.temporadas, 10);
  });

  test('Comentario.toMap tiene id, serie y comentario', () {
    const c = Comentario(id: '1', serie: 'Friends', comentario: 'Muy buena');
    expect(c.toMap(), {'id': '1', 'serie': 'Friends', 'comentario': 'Muy buena'});
  });
}
