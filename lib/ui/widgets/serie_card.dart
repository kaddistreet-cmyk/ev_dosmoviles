import 'package:evaluados/data/models/serie.dart';
import 'package:material_ui/material_ui.dart';

class SerieCard extends StatelessWidget {
  final Serie serie;
  final VoidCallback alTocar;

  const SerieCard({super.key, required this.serie, required this.alTocar});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: alTocar,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Imagen de internet; si no carga, se muestra un ícono
              Image.network(
                serie.imagen,
                width: 90,
                height: 130,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const SizedBox(
                  width: 90,
                  height: 130,
                  child: Icon(Icons.tv, size: 40),
                ),
              ),
              const SizedBox(width: 12),
              // Expanded: los textos ocupan el ancho libre
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      serie.titulo,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(serie.descripcion),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
