import 'package:flutter/material.dart';
import '../models/transporte_models.dart';

class FiscalizacionController extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  String _busqueda = '';
  String _distritoFiltro = 'Todos';

  final List<EmpresaTransporte> _empresas = [
    const EmpresaTransporte(
      codigoRuta: 'RT-01',
      nombreEmpresa: 'E.T. Servicio Rápido S.A.',
      corredorVial: 'San Jerónimo - Av. La Cultura - Centro',
      distritoPrincipal: 'San Jerónimo',
      horarioOperacion: '05:30 - 22:30',
      frecuenciaMinutos: 'Cada 4 min',
      colorUnidad: Color(0xFF0284C7),
      distintivoVisual: 'Bus Azul / Franja Blanca',
      tramosRecorrido: ['Control San Jerónimo', 'Larapa (UAC)', 'UNSAAC', 'Av. La Cultura', 'Plaza Limacpampa'],
      viajesSinInfraccion: 42,
      totalEvaluaciones: 50,
    ),
    const EmpresaTransporte(
      codigoRuta: 'RT-02',
      nombreEmpresa: 'E.T. Inka Express',
      corredorVial: 'Larapa (UAC) - Av. La Cultura - Santiago',
      distritoPrincipal: 'San Jerónimo',
      horarioOperacion: '05:45 - 22:15',
      frecuenciaMinutos: 'Cada 5 min',
      colorUnidad: Color(0xFFDC2626),
      distintivoVisual: 'Bus Rojo / Techo Blanco',
      tramosRecorrido: ['Campus UAC Larapa', 'Hospital Regional', 'Garcilaso', 'Puente Grau', 'Zarzuela'],
      viajesSinInfraccion: 35,
      totalEvaluaciones: 50,
    ),
    const EmpresaTransporte(
      codigoRuta: 'RT-03',
      nombreEmpresa: 'E.T. El Dorado',
      corredorVial: 'Kayra - Av. La Cultura - Centro Histórico',
      distritoPrincipal: 'San Jerónimo',
      horarioOperacion: '05:30 - 22:00',
      frecuenciaMinutos: 'Cada 5 min',
      colorUnidad: Color(0xFFD97706),
      distintivoVisual: 'Bus Dorado / Franja Negra',
      tramosRecorrido: ['Granja Kayra', 'San Jerónimo', 'Marcavalle', 'Óvalo Pachacútec', 'Av. El Sol'],
      viajesSinInfraccion: 44,
      totalEvaluaciones: 50,
    ),
    const EmpresaTransporte(
      codigoRuta: 'RT-04',
      nombreEmpresa: 'E.T. Imperial Cusco',
      corredorVial: 'Wanchaq - Av. Ejército - Poroy',
      distritoPrincipal: 'Wanchaq',
      horarioOperacion: '06:00 - 21:30',
      frecuenciaMinutos: 'Cada 7 min',
      colorUnidad: Color(0xFF7C3AED),
      distintivoVisual: 'Bus Blanco / Franja Morada',
      tramosRecorrido: ['Estación Wanchaq', 'Plaza Túpac Amaru', 'Puente Grau', 'Av. Ejército', 'Arco Tica Tica'],
      viajesSinInfraccion: 31,
      totalEvaluaciones: 50,
    ),
    const EmpresaTransporte(
      codigoRuta: 'RT-05',
      nombreEmpresa: 'E.T. Liebre / Batman',
      corredorVial: 'San Sebastián - Vía Expresa - Santiago',
      distritoPrincipal: 'San Sebastián',
      horarioOperacion: '05:30 - 22:30',
      frecuenciaMinutos: 'Cada 4 min',
      colorUnidad: Color(0xFF1E293B),
      distintivoVisual: 'Bus Negro / Franja Amarilla',
      tramosRecorrido: ['Alto Qosqo', 'Plaza San Sebastián', 'Vía Expresa', 'Terminal Terrestre', 'Coripata'],
      viajesSinInfraccion: 38,
      totalEvaluaciones: 50,
    ),
    const EmpresaTransporte(
      codigoRuta: 'RT-06',
      nombreEmpresa: 'E.T. C4M Ciudad Imperial',
      corredorVial: 'San Sebastián - Av. La Cultura - Centro',
      distritoPrincipal: 'San Sebastián',
      horarioOperacion: '05:40 - 22:00',
      frecuenciaMinutos: 'Cada 5 min',
      colorUnidad: Color(0xFF16A34A),
      distintivoVisual: 'Bus Verde Esmeralda',
      tramosRecorrido: ['Quispiquilla', 'Real Plaza', 'UNSAAC', 'Hospital Regional', 'Limacpampa'],
      viajesSinInfraccion: 41,
      totalEvaluaciones: 50,
    ),
    const EmpresaTransporte(
      codigoRuta: 'RT-07',
      nombreEmpresa: 'E.T. Correcaminos',
      corredorVial: 'Túpac Amaru - Wanchaq - Centro',
      distritoPrincipal: 'San Sebastián',
      horarioOperacion: '05:50 - 21:50',
      frecuenciaMinutos: 'Cada 6 min',
      colorUnidad: Color(0xFFEA580C),
      distintivoVisual: 'Bus Naranja / Blanco',
      tramosRecorrido: ['Urb. Túpac Amaru', 'Av. Collasuyo', 'Magisterio', 'Av. Garcilaso', 'San Pedro'],
      viajesSinInfraccion: 34,
      totalEvaluaciones: 50,
    ),
    const EmpresaTransporte(
      codigoRuta: 'RT-08',
      nombreEmpresa: 'E.T. Satélite S.A.',
      corredorVial: 'San Jerónimo - Vía Expresa - Wanchaq',
      distritoPrincipal: 'San Jerónimo',
      horarioOperacion: '05:30 - 22:15',
      frecuenciaMinutos: 'Cada 5 min',
      colorUnidad: Color(0xFF0D9488),
      distintivoVisual: 'Bus Turquesa / Gris',
      tramosRecorrido: ['Patapata', 'Larapa', 'Vía Expresa', 'Óvalo Libertadores', 'Mercado Wanchaq'],
      viajesSinInfraccion: 43,
      totalEvaluaciones: 50,
    ),
    const EmpresaTransporte(
      codigoRuta: 'RT-09',
      nombreEmpresa: 'E.T. Wimpillay',
      corredorVial: 'Wimpillay - Aeropuerto - Centro',
      distritoPrincipal: 'San Sebastián',
      horarioOperacion: '05:45 - 22:00',
      frecuenciaMinutos: 'Cada 6 min',
      colorUnidad: Color(0xFF2563EB),
      distintivoVisual: 'Bus Azul Marino / Celeste',
      tramosRecorrido: ['Wimpillay', 'Av. Velasco Astete', 'Óvalo Pachacútec', 'Av. El Sol', 'Plaza San Francisco'],
      viajesSinInfraccion: 39,
      totalEvaluaciones: 50,
    ),
    const EmpresaTransporte(
      codigoRuta: 'RT-10',
      nombreEmpresa: 'E.T. Arco Iris',
      corredorVial: 'Tica Tica - Centro - Magisterio',
      distritoPrincipal: 'Cusco Centro',
      horarioOperacion: '06:00 - 21:40',
      frecuenciaMinutos: 'Cada 6 min',
      colorUnidad: Color(0xFFDB2777),
      distintivoVisual: 'Bus Blanco / Franjas Multicolor',
      tramosRecorrido: ['Sencca', 'Arco Tica Tica', 'Av. Alta', 'Av. La Cultura', 'Magisterio II Etapa'],
      viajesSinInfraccion: 40,
      totalEvaluaciones: 50,
    ),
    const EmpresaTransporte(
      codigoRuta: 'RT-11',
      nombreEmpresa: 'E.T. Chaski Bus',
      corredorVial: 'Saylla - San Jerónimo - Wanchaq',
      distritoPrincipal: 'San Jerónimo',
      horarioOperacion: '05:30 - 21:30',
      frecuenciaMinutos: 'Cada 8 min',
      colorUnidad: Color(0xFFB91C1C),
      distintivoVisual: 'Bus Guinda / Dorado',
      tramosRecorrido: ['Saylla', 'Angostura', 'UAC Larapa', 'Hospital Regional', 'Estación Wanchaq'],
      viajesSinInfraccion: 37,
      totalEvaluaciones: 50,
    ),
    const EmpresaTransporte(
      codigoRuta: 'RT-12',
      nombreEmpresa: 'E.T. Señor de Huanca',
      corredorVial: 'Santiago - Huancaro - Av. La Cultura',
      distritoPrincipal: 'Santiago',
      horarioOperacion: '05:50 - 22:00',
      frecuenciaMinutos: 'Cada 6 min',
      colorUnidad: Color(0xFF4F46E5),
      distintivoVisual: 'Bus Índigo / Blanco',
      tramosRecorrido: ['Huancaro', 'Terminal Terrestre', 'Av. Huayruropata', 'UNSAAC', 'Real Plaza'],
      viajesSinInfraccion: 42,
      totalEvaluaciones: 50,
    ),
  ];

  final List<ReporteCiudadano> _reportes = [
    ReporteCiudadano(
      empresa: 'E.T. Inka Express',
      placa: 'X3B-741',
      paradero: 'Paradero Universidad Andina (Larapa)',
      tipoIncidencia: 'Negativa a cobrar medio pasaje universitario (S/ 0.50)',
      esInfraccion: true,
      coordenadasGps: '-13.5364, -71.9082 (GPS Verificado)',
      fecha: DateTime.now().subtract(const Duration(minutes: 14)),
    ),
    ReporteCiudadano(
      empresa: 'E.T. El Dorado',
      placa: 'X1K-892',
      paradero: 'Paradero Hospital Regional / UNSAAC',
      tipoIncidencia: 'Respeto de paradero autorizado y tarifa vigente',
      esInfraccion: false,
      coordenadasGps: '-13.5226, -71.9567 (GPS Verificado)',
      fecha: DateTime.now().subtract(const Duration(minutes: 38)),
    ),
  ];

  final List<ParaderoAutorizado> _paraderos = const [
    ParaderoAutorizado(
      nombre: 'Paradero Universidad Andina (UAC - Larapa)',
      distrito: 'San Jerónimo',
      referencia: 'Frente a puerta principal Campus Larapa',
      latitud: -13.5364,
      longitud: -71.9082,
      rutasAutorizadas: ['RT-01', 'RT-02', 'RT-03', 'RT-08', 'RT-11'],
    ),
    ParaderoAutorizado(
      nombre: 'Paradero Hospital Regional / UNSAAC',
      distrito: 'Wanchaq',
      referencia: 'Av. de la Cultura cdra. 14',
      latitud: -13.5226,
      longitud: -71.9567,
      rutasAutorizadas: ['RT-01', 'RT-02', 'RT-03', 'RT-06', 'RT-11', 'RT-12'],
    ),
    ParaderoAutorizado(
      nombre: 'Paradero Real Plaza / Av. Collasuyo',
      distrito: 'San Sebastián',
      referencia: 'Frente al ingreso peatonal Real Plaza Cusco',
      latitud: -13.5258,
      longitud: -71.9465,
      rutasAutorizadas: ['RT-06', 'RT-07', 'RT-12'],
    ),
    ParaderoAutorizado(
      nombre: 'Paradero Plaza Túpac Amaru',
      distrito: 'Wanchaq',
      referencia: 'Esquina Av. Garcilaso con Huayruropata',
      latitud: -13.5251,
      longitud: -71.9669,
      rutasAutorizadas: ['RT-02', 'RT-04', 'RT-07'],
    ),
    ParaderoAutorizado(
      nombre: 'Paradero Puente Grau / Av. Ejército',
      distrito: 'Cusco / Santiago',
      referencia: 'Acceso principal Puente Grau',
      latitud: -13.5229,
      longitud: -71.9815,
      rutasAutorizadas: ['RT-02', 'RT-04', 'RT-05'],
    ),
    ParaderoAutorizado(
      nombre: 'Paradero Terminal Terrestre / Vía Expresa',
      distrito: 'Santiago',
      referencia: 'Óvalo Pachacútec - Vía Expresa',
      latitud: -13.5318,
      longitud: -71.9678,
      rutasAutorizadas: ['RT-05', 'RT-08', 'RT-12'],
    ),
  ];

  ThemeMode get themeMode => _themeMode;
  String get busqueda => _busqueda;
  String get distritoFiltro => _distritoFiltro;
  List<EmpresaTransporte> get empresas => List.unmodifiable(_empresas);
  List<ReporteCiudadano> get reportes => List.unmodifiable(_reportes);
  List<ParaderoAutorizado> get paraderos => _paraderos;

  List<EmpresaTransporte> get empresasFiltradas {
    return _empresas.where((e) {
      final coincideDistrito =
          _distritoFiltro == 'Todos' || e.distritoPrincipal == _distritoFiltro;
      final q = _busqueda.trim().toLowerCase();
      final coincideTexto = q.isEmpty ||
          e.nombreEmpresa.toLowerCase().contains(q) ||
          e.codigoRuta.toLowerCase().contains(q) ||
          e.corredorVial.toLowerCase().contains(q);
      return coincideDistrito && coincideTexto;
    }).toList();
  }

  int get totalEvaluaciones =>
      _empresas.fold(0, (sum, e) => sum + e.totalEvaluaciones);

  int get totalSinInfraccion =>
      _empresas.fold(0, (sum, e) => sum + e.viajesSinInfraccion);

  int get cumplimientoUrbanoGlobal {
    if (totalEvaluaciones == 0) return 100;
    return ((totalSinInfraccion / totalEvaluaciones) * 100).round();
  }

  void alternarTema() {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void actualizarBusqueda(String valor) {
    _busqueda = valor;
    notifyListeners();
  }

  void cambiarDistritoFiltro(String distrito) {
    _distritoFiltro = distrito;
    notifyListeners();
  }

  void registrarIncidencia({
    required EmpresaTransporte empresa,
    required String placa,
    required String paradero,
    required String tipoIncidencia,
    required bool esInfraccion,
    required String coordenadasGps,
    String? rutaFotoPath,
  }) {
    final idx =
        _empresas.indexWhere((e) => e.codigoRuta == empresa.codigoRuta);
    if (idx != -1) {
      _empresas[idx] =
          _empresas[idx].registrarReporte(esInfraccion: esInfraccion);
    }

    _reportes.insert(
      0,
      ReporteCiudadano(
        empresa: empresa.nombreEmpresa,
        placa: placa.toUpperCase(),
        paradero: paradero,
        tipoIncidencia: tipoIncidencia,
        esInfraccion: esInfraccion,
        coordenadasGps: coordenadasGps,
        rutaFotoPath: rutaFotoPath,
        fecha: DateTime.now(),
      ),
    );
    notifyListeners();
  }
}
