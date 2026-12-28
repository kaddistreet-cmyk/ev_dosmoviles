class Serie {
  final String titulo;
  final int anio;
  final String descripcion;
  final String url;
  final String trailer;
  final String imagen;
  final int temporadas;
  final String creador;

  const Serie({
    required this.titulo,
    required this.anio,
    required this.descripcion,
    required this.url,
    required this.trailer,
    required this.imagen,
    required this.temporadas,
    required this.creador,
  });

  /// MAP → OBJETO: `info` y `metadata` son Maps dentro del Map principal.
  factory Serie.fromJson(Map<String, dynamic> json) {
    final info = json['info'] as Map<String, dynamic>? ?? {};
    final metadata = json['metadata'] as Map<String, dynamic>? ?? {};
    return Serie(
      titulo: json['titulo'] as String? ?? '',
      anio: json['anio'] as int? ?? 0,
      descripcion: json['descripcion'] as String? ?? '',
      url: info['url'] as String? ?? '',
      trailer: info['trailer'] as String? ?? '',
      imagen: info['imagen'] as String? ?? '',
      temporadas: metadata['temporadas'] as int? ?? 0,
      creador: metadata['creador'] as String? ?? '',
    );
  }
}
