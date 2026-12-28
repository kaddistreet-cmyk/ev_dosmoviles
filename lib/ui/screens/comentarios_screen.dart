import 'package:evaluados/data/models/comentario.dart';
import 'package:evaluados/data/models/serie.dart';
import 'package:evaluados/data/services/api_service.dart';
import 'package:evaluados/data/services/comentarios_repositorio.dart';
import 'package:evaluados/ui/theme/app_estilos.dart';
import 'package:evaluados/ui/widgets/alerta.dart';
import 'package:evaluados/ui/widgets/boton_principal.dart';
import 'package:evaluados/ui/widgets/campo_texto.dart';
import 'package:evaluados/ui/widgets/menu_drawer.dart';
import 'package:material_ui/material_ui.dart';

class ComentariosScreen extends StatefulWidget {
  const ComentariosScreen({super.key});

  @override
  State<ComentariosScreen> createState() => _ComentariosScreenState();
}

class _ComentariosScreenState extends State<ComentariosScreen> {
  final _formKey = GlobalKey<FormState>();
  final _comentario = TextEditingController();
  late final Future<List<Serie>> _series; // opciones de la lista
  late String _id; // generado por Firebase
  String? _serie; // título elegido; null = todavía no elige
  bool _enviando = false;

  /// Se ejecuta UNA sola vez: pide las series y el primer id.
  @override
  void initState() {
    super.initState();
    _series = apiService.obtenerSeries();
    _id = comentariosRepositorio.nuevoId();
  }

  @override
  void dispose() {
    _comentario.dispose();
    super.dispose();
  }

  /// Valida, arma el objeto Comentario y lo guarda en Firebase.
  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _enviando = true);

    final nuevo = Comentario(
      id: _id,
      serie: _serie!, // el formulario ya validó que no sea null
      comentario: _comentario.text.trim(),
    );

    try {
      await comentariosRepositorio.guardar(nuevo);
      if (!mounted) return; // la pantalla pudo cerrarse mientras esperaba
      // Prepara el formulario para el siguiente comentario
      _comentario.clear();
      setState(() {
        _serie = null;
        _id = comentariosRepositorio.nuevoId();
      });
      await mostrarAlerta(context,
          titulo: 'Comentario guardado',
          mensaje: 'Se guardó el comentario de «${nuevo.serie}».');
    } catch (e) {
      debugPrint('Error al guardar: $e');
      if (!mounted) return;
      await mostrarAlerta(context,
          titulo: 'Error', mensaje: 'No se pudo guardar el comentario.');
    } finally {
      // Pase lo que pase, el botón vuelve a habilitarse
      if (mounted) setState(() => _enviando = false);
    }
  }

  /// Dibuja el formulario cuando las series ya llegaron de la API.
  Widget _formulario(List<Serie> series) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: AppEstilos.paddingPantalla,
        children: [
          // Solo muestra el id: el usuario no puede escribirlo
          InputDecorator(
            decoration: const InputDecoration(
              labelText: 'ID de comentario',
              prefixIcon: Icon(Icons.tag),
            ),
            child: Text(_id),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: _serie,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Serie',
              prefixIcon: Icon(Icons.tv),
            ),
            items: [
              for (final s in series)
                DropdownMenuItem(value: s.titulo, child: Text(s.titulo)),
            ],
            onChanged: (titulo) => setState(() => _serie = titulo),
            validator: (v) => v == null ? 'Seleccione una serie' : null,
          ),
          const SizedBox(height: 16),
          CampoTexto(
            controlador: _comentario,
            etiqueta: 'Comentario',
            icono: Icons.comment,
            lineas: 4,
          ),
          BotonPrincipal(
            texto: 'Guardar',
            icono: Icons.save,
            cargando: _enviando,
            alPresionar: _guardar,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Comentarios')),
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
          return _formulario(snapshot.data!);
        },
      ),
    );
  }
}
