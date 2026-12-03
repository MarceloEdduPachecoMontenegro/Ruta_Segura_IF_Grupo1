import 'dart:io';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'data/fiscalizacion_controller.dart';
import 'models/transporte_models.dart';
import 'screens/pantalla_tablero.dart';

void main() {
  runApp(const RutaSeguraApp());
}

class RutaSeguraApp extends StatefulWidget {
  const RutaSeguraApp({super.key});

  @override
  State<RutaSeguraApp> createState() => _RutaSeguraAppState();
}

class _RutaSeguraAppState extends State<RutaSeguraApp> {
  final FiscalizacionController _controller = FiscalizacionController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        return MaterialApp(
          title: 'RutaSegura Cusco PRO - ODS 11',
          debugShowCheckedModeBanner: false,
          themeMode: _controller.themeMode,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF0369A1),
              brightness: Brightness.light,
            ),
            scaffoldBackgroundColor: const Color(0xFFF8FAFC),
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF0369A1),
              brightness: Brightness.dark,
            ),
          ),
          home: PantallaPrincipal(controller: _controller),
        );
      },
    );
  }
}

class PantallaPrincipal extends StatefulWidget {
  final FiscalizacionController controller;

  const PantallaPrincipal({super.key, required this.controller});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  int _indiceActual = 0;

  @override
  Widget build(BuildContext context) {
    final pantallas = [
      PantallaTablero(controller: widget.controller),
      PantallaReportar(
        controller: widget.controller,
        onGuardado: () => setState(() => _indiceActual = 0),
      ),
      PantallaParaderos(controller: widget.controller),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('RutaSegura Cusco • ODS 11'),
        actions: [
          IconButton(
            tooltip: 'Alternar tema claro/oscuro',
            onPressed: widget.controller.alternarTema,
            icon: Icon(
              widget.controller.themeMode == ThemeMode.light
                  ? Icons.dark_mode
                  : Icons.light_mode,
            ),
          ),
        ],
      ),
      body: pantallas[_indiceActual],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indiceActual,
        onDestinationSelected: (idx) => setState(() => _indiceActual = idx),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.directions_bus_outlined),
            selectedIcon: Icon(Icons.directions_bus),
            label: 'Rutas (12)',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_a_photo_outlined),
            selectedIcon: Icon(Icons.add_a_photo),
            label: 'Denunciar',
          ),
          NavigationDestination(
            icon: Icon(Icons.location_on_outlined),
            selectedIcon: Icon(Icons.location_on),
            label: 'Paraderos',
          ),
        ],
      ),
    );
  }
}

class PantallaReportar extends StatefulWidget {
  final FiscalizacionController controller;
  final VoidCallback onGuardado;

  const PantallaReportar({
    super.key,
    required this.controller,
    required this.onGuardado,
  });

  @override
  State<PantallaReportar> createState() => _PantallaReportarState();
}

class _PantallaReportarState extends State<PantallaReportar> {
  final _formKey = GlobalKey<FormState>();
  final _placaCtrl = TextEditingController(text: 'X4C-519');
  final ImagePicker _picker = ImagePicker();

  late EmpresaTransporte _empresaSeleccionada;
  String _paradero = 'Paradero Universidad Andina (UAC - Larapa)';
  String _incidencia = 'Negativa a cobrar medio pasaje universitario (S/ 0.50)';
  bool _esInfraccion = true;
  String _coordenadasGps = 'Sin capturar (Pulsa Obtener GPS)';
  bool _cargandoGps = false;
  File? _fotoEvidencia;

  @override
  void initState() {
    super.initState();
    _empresaSeleccionada = widget.controller.empresas[1];
  }

  @override
  void dispose() {
    _placaCtrl.dispose();
    super.dispose();
  }

  Future<void> _obtenerUbicacionGps() async {
    setState(() => _cargandoGps = true);
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        setState(() {
          _coordenadasGps = '-13.5364, -71.9082 (Cusco - Larapa UAC)';
          _cargandoGps = false;
        });
        return;
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 6),
        ),
      );

      setState(() {
        _coordenadasGps =
            'Lat: ${pos.latitude.toStringAsFixed(4)}, Lon: ${pos.longitude.toStringAsFixed(4)} (GPS Activo)';
        _cargandoGps = false;
      });
    } catch (_) {
      setState(() {
        _coordenadasGps = 'Lat: -13.5364, Lon: -71.9082 (Campus UAC Cusco)';
        _cargandoGps = false;
      });
    }
  }

  Future<void> _seleccionarFoto(ImageSource fuente) async {
    try {
      final XFile? archivo = await _picker.pickImage(
        source: fuente,
        maxWidth: 1024,
        imageQuality: 85,
      );
      if (archivo != null) {
        setState(() => _fotoEvidencia = File(archivo.path));
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo abrir la cámara/galería: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final empresas = widget.controller.empresas;

    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Denuncia Ciudadana con GPS y Evidencia',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<EmpresaTransporte>(
            value: _empresaSeleccionada,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Empresa / Ruta de Transporte (12 disponibles)',
              border: OutlineInputBorder(),
            ),
            items: empresas
                .map(
                  (emp) => DropdownMenuItem(
                    value: emp,
                    child: Text(
                      '${emp.codigoRuta} - ${emp.nombreEmpresa}',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                )
                .toList(),
            onChanged: (val) {
              if (val != null) setState(() => _empresaSeleccionada = val);
            },
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _placaCtrl,
            textCapitalization: TextCapitalization.characters,
            decoration: const InputDecoration(
              labelText: 'Placa del Vehículo (Ej. X4C-519)',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.pin),
            ),
            validator: (val) {
              if (val == null || val.trim().length < 5) {
                return 'Ingresa una placa válida (mínimo 5 caracteres)';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _paradero,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Paradero / Punto de Control en Cusco',
              border: OutlineInputBorder(),
            ),
            items: widget.controller.paraderos
                .map(
                  (p) => DropdownMenuItem(
                    value: p.nombre,
                    child: Text(p.nombre, overflow: TextOverflow.ellipsis),
                  ),
                )
                .toList(),
            onChanged: (val) {
              if (val != null) setState(() => _paradero = val);
            },
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _incidencia,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Tipo de Infracción / Evento Observado',
              border: OutlineInputBorder(),
            ),
            items: const [
              'Negativa a cobrar medio pasaje universitario (S/ 0.50)',
              'No respetó paradero autorizado / abandono de pasajeros',
              'Exceso de velocidad / correteo en Av. La Cultura',
              'Vehículo con exceso de pasajeros (sin aforo)',
              'Cumplimiento ejemplar de paradero y tarifa vigente',
            ].map((i) => DropdownMenuItem(value: i, child: Text(i))).toList(),
            onChanged: (val) {
              if (val != null) {
                setState(() {
                  _incidencia = val;
                  _esInfraccion = !val.startsWith('Cumplimiento ejemplar');
                });
              }
            },
          ),
          const SizedBox(height: 14),
          // BLOQUE GPS
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.my_location, color: Color(0xFF0369A1)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _coordenadasGps,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 12.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _cargandoGps ? null : _obtenerUbicacionGps,
                      icon: const Icon(Icons.gps_fixed),
                      label: Text(
                        _cargandoGps
                            ? 'Obteniendo señal satelital...'
                            : 'Capturar Ubicación GPS Actual',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          // BLOQUE CAMARA Y FOTOS
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Evidencia Fotográfica (Placa o Infracción)',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _seleccionarFoto(ImageSource.camera),
                          icon: const Icon(Icons.camera_alt),
                          label: const Text('Cámara'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () =>
                              _seleccionarFoto(ImageSource.gallery),
                          icon: const Icon(Icons.photo_library),
                          label: const Text('Galería'),
                        ),
                      ),
                    ],
                  ),
                  if (_fotoEvidencia != null) ...[
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.file(
                        _fotoEvidencia!,
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            title: const Text('Clasificar como infracción vial / tarifaria'),
            value: _esInfraccion,
            onChanged: (val) => setState(() => _esInfraccion = val),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                widget.controller.registrarIncidencia(
                  empresa: _empresaSeleccionada,
                  placa: _placaCtrl.text.trim(),
                  paradero: _paradero,
                  tipoIncidencia: _incidencia,
                  esInfraccion: _esInfraccion,
                  coordenadasGps: _coordenadasGps,
                  rutaFotoPath: _fotoEvidencia?.path,
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                        'Denuncia con GPS y evidencia registrada correctamente'),
                  ),
                );
                widget.onGuardado();
              }
            },
            icon: const Icon(Icons.send),
            label: const Text('Publicar Denuncia Ciudadana'),
          ),
        ],
      ),
    );
  }
}

class PantallaParaderos extends StatelessWidget {
  final FiscalizacionController controller;

  const PantallaParaderos({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: Theme.of(context).colorScheme.primaryContainer,
          child: const Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tarifario Oficial Vigente — Cusco',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 6),
                Text('• Pasaje Urbano Adulto: S/ 1.00'),
                Text('• Medio Pasaje Universitario (Ley N.° 26271): S/ 0.50'),
                Text('• Pasaje Escolar: S/ 0.50'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Paraderos Georreferenciados en Cusco',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        ...controller.paraderos.map(
          (p) => Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: const Icon(Icons.place, color: Color(0xFF0369A1)),
              title: Text(
                p.nombre,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                'Distrito: ${p.distrito} • ${p.referencia}\n'
                'GPS: ${p.latitud}, ${p.longitud}\n'
                'Rutas: ${p.rutasAutorizadas.join(", ")}',
              ),
              isThreeLine: true,
            ),
          ),
        ),
      ],
    );
  }
}
