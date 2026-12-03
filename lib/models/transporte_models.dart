import 'package:flutter/material.dart';

class EmpresaTransporte {
  final String codigoRuta;
  final String nombreEmpresa;
  final String corredorVial;
  final String distritoPrincipal;
  final String horarioOperacion;
  final String frecuenciaMinutos;
  final Color colorUnidad;
  final String distintivoVisual;
  final List<String> tramosRecorrido;
  final int viajesSinInfraccion;
  final int totalEvaluaciones;

  const EmpresaTransporte({
    required this.codigoRuta,
    required this.nombreEmpresa,
    required this.corredorVial,
    required this.distritoPrincipal,
    required this.horarioOperacion,
    required this.frecuenciaMinutos,
    required this.colorUnidad,
    required this.distintivoVisual,
    required this.tramosRecorrido,
    required this.viajesSinInfraccion,
    required this.totalEvaluaciones,
  });

  int get porcentajeCumplimiento {
    if (totalEvaluaciones == 0) return 100;
    return ((viajesSinInfraccion / totalEvaluaciones) * 100)
        .round()
        .clamp(0, 100);
  }

  int get totalInfracciones => totalEvaluaciones - viajesSinInfraccion;

  EmpresaTransporte registrarReporte({required bool esInfraccion}) {
    return EmpresaTransporte(
      codigoRuta: codigoRuta,
      nombreEmpresa: nombreEmpresa,
      corredorVial: corredorVial,
      distritoPrincipal: distritoPrincipal,
      horarioOperacion: horarioOperacion,
      frecuenciaMinutos: frecuenciaMinutos,
      colorUnidad: colorUnidad,
      distintivoVisual: distintivoVisual,
      tramosRecorrido: tramosRecorrido,
      viajesSinInfraccion:
          esInfraccion ? viajesSinInfraccion : viajesSinInfraccion + 1,
      totalEvaluaciones: totalEvaluaciones + 1,
    );
  }
}

class ReporteCiudadano {
  final String empresa;
  final String placa;
  final String paradero;
  final String tipoIncidencia;
  final bool esInfraccion;
  final String coordenadasGps;
  final String? rutaFotoPath;
  final DateTime fecha;

  const ReporteCiudadano({
    required this.empresa,
    required this.placa,
    required this.paradero,
    required this.tipoIncidencia,
    required this.esInfraccion,
    required this.coordenadasGps,
    this.rutaFotoPath,
    required this.fecha,
  });
}

class ParaderoAutorizado {
  final String nombre;
  final String distrito;
  final String referencia;
  final double latitud;
  final double longitud;
  final List<String> rutasAutorizadas;

  const ParaderoAutorizado({
    required this.nombre,
    required this.distrito,
    required this.referencia,
    required this.latitud,
    required this.longitud,
    required this.rutasAutorizadas,
  });
}
