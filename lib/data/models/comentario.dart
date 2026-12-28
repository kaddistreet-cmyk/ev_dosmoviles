class Comentario {
  final String id;
  final String serie;
  final String comentario;

  const Comentario({
    required this.id,
    required this.serie,
    required this.comentario,
  });

  /// OBJETO → MAP: lo que se escribe en Firebase con set().
  Map<String, dynamic> toMap() => {
        'id': id,
        'serie': serie,
        'comentario': comentario,
      };
}
