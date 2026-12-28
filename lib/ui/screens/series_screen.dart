import 'package:evaluados/data/models/serie.dart';
import 'package:evaluados/data/services/api_service.dart';
import 'package:evaluados/ui/widgets/alerta.dart';
import 'package:evaluados/ui/widgets/menu_drawer.dart';
import 'package:evaluados/ui/widgets/serie_card.dart';
import 'package:material_ui/material_ui.dart';

class SeriesScreen extends StatefulWidget {
  const SeriesScreen({super.key});

  @override
  State<SeriesScreen> createState() => _SeriesScreenState();
}

class _SeriesScreenState extends State<SeriesScreen> {
  late final Future<List<Serie>> _series;

  /// Se ejecuta UNA sola vez: aquí se pide la carga (nunca en build, que
  /// se repite muchas veces).
  @override
  void initState() {
    super.initState();
    _series = apiService.obtenerSeries();
  }

  /// Muestra en una Alerta los datos que no están en la lista.
  void _mostrarInformacion(Serie s) {
    mostrarAlerta(
      context,
      titulo: s.titulo,
      mensaje: 'Año: ${s.anio}\n'
          'Temporadas: ${s.temporadas}\n'
          'Creador: ${s.creador}\n\n'
          'IMDb: ${s.url}\n\n'
          'Tráiler: ${s.trailer}',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lista de series')),
      drawer: const MenuDrawer(),
      body: FutureBuilder<List<Serie>>(
        future: _series,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            debugPrint('Error de la API: ${snapshot.error}');
            return const Center(child: Text('No se pudieron cargar las series'));
          }
          final series = snapshot.data!;
          return ListView.builder(
            itemCount: series.length,
            itemBuilder: (context, index) {
              final serie = series[index];
              return SerieCard(
                serie: serie,
                alTocar: () => _mostrarInformacion(serie),
              );
            },
          );
        },
      ),
    );
  }
}
