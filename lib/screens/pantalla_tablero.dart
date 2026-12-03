import 'dart:io';
import 'package:flutter/material.dart';
import '../data/fiscalizacion_controller.dart';
import '../models/transporte_models.dart';

class PantallaTablero extends StatelessWidget {
  final FiscalizacionController controller;

  const PantallaTablero({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final listaEmpresas = controller.empresasFiltradas;
    const distritos = [
      'Todos',
      'San Jerónimo',
      'Wanchaq',
      'San Sebastián',
      'Santiago',
      'Cusco Centro',
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildEncabezadoResponsivo(context, isDark),
        const SizedBox(height: 14),
        TextField(
          onChanged: controller.actualizarBusqueda,
          decoration: InputDecoration(
            hintText: 'Buscar ruta (RT-01), empresa o avenida...',
            prefixIcon: const Icon(Icons.search),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            isDense: true,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 38,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: distritos.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, i) {
              final d = distritos[i];
              final seleccionado = controller.distritoFiltro == d;
              return ChoiceChip(
                label: Text(d),
                selected: seleccionado,
                onSelected: (_) => controller.cambiarDistritoFiltro(d),
              );
            },
          ),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Flota Fiscalizada (${listaEmpresas.length} rutas)',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            Text(
              'Toca una ruta para ver recorrido',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        const SizedBox(height: 10),
        ...listaEmpresas.map(
          (emp) => _buildTarjetaEmpresa(context, emp, isDark),
        ),
        const SizedBox(height: 16),
        Text(
          'Bitácora de Denuncias con Evidencia y GPS',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        ...controller.reportes.take(6).map(
              (rep) => _buildTarjetaReporte(context, rep),
            ),
      ],
    );
  }

  Widget _buildEncabezadoResponsivo(BuildContext context, bool isDark) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = constraints.maxWidth >= 600;
        final global = controller.cumplimientoUrbanoGlobal;

        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? [const Color(0xFF0F172A), const Color(0xFF1E3A5F)]
                  : [const Color(0xFF0369A1), const Color(0xFF0284C7)],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.directions_bus_filled,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Observatorio Vial Cusco',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'ODS 11.2 • 12 Rutas Urbanas Monitoreadas',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '$global%',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0369A1),
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),
              if (isTablet) ...[
                const Divider(height: 24, color: Colors.white24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Evaluaciones: ${controller.totalEvaluaciones}',
                      style: const TextStyle(color: Colors.white),
                    ),
                    const Text(
                      'GPS & Evidencia Fotográfica Activos',
                      style: TextStyle(color: Colors.white),
                    ),
                    const Text(
                      'Municipalidad del Cusco',
                      style: TextStyle(
                        color: Colors.amberAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildTarjetaEmpresa(
    BuildContext context,
    EmpresaTransporte empresa,
    bool isDark,
  ) {
    final pct = empresa.porcentajeCumplimiento;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _mostrarDetalleRuta(context, empresa),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _buildIlustracionBus(empresa),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 7, vertical: 2),
                              decoration: BoxDecoration(
                                color: empresa.colorUnidad.withOpacity(0.16),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                empresa.codigoRuta,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11.5,
                                  color: empresa.colorUnidad,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                empresa.nombreEmpresa,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.5,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          empresa.corredorVial,
                          style: Theme.of(context).textTheme.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          '${empresa.distintivoVisual} • ${empresa.frecuenciaMinutos}',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: isDark ? Colors.white60 : Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '$pct%',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color:
                              pct >= 80 ? Colors.green : Colors.orange.shade700,
                        ),
                      ),
                      Text(
                        '${empresa.totalInfracciones} inf.',
                        style: const TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 10),
              _buildBarraProporcional(pct, isDark),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIlustracionBus(EmpresaTransporte empresa) {
    return Container(
      width: 56,
      height: 52,
      decoration: BoxDecoration(
        color: empresa.colorUnidad.withOpacity(0.14),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: empresa.colorUnidad.withOpacity(0.45)),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.directions_bus_rounded,
            size: 32,
            color: empresa.colorUnidad,
          ),
          Positioned(
            bottom: 3,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
              decoration: BoxDecoration(
                color: empresa.colorUnidad,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                empresa.codigoRuta,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _mostrarDetalleRuta(BuildContext context, EmpresaTransporte empresa) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildIlustracionBus(empresa),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${empresa.codigoRuta} • ${empresa.nombreEmpresa}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        'Horario: ${empresa.horarioOperacion} (${empresa.frecuenciaMinutos})',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            const Text(
              'Tramos y Paraderos Principales del Recorrido:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: empresa.tramosRecorrido
                  .map(
                    (t) => Chip(
                      avatar: Icon(
                        Icons.place,
                        size: 16,
                        color: empresa.colorUnidad,
                      ),
                      label: Text(t, style: const TextStyle(fontSize: 12)),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTarjetaReporte(BuildContext context, ReporteCiudadano rep) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  rep.esInfraccion
                      ? Icons.warning_amber_rounded
                      : Icons.verified_rounded,
                  color: rep.esInfraccion ? Colors.red : Colors.green,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${rep.empresa} • Placa ${rep.placa}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(rep.tipoIncidencia),
            const SizedBox(height: 4),
            Text(
              '📍 ${rep.paradero}\n🛰️ ${rep.coordenadasGps}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            if (rep.rutaFotoPath != null &&
                File(rep.rutaFotoPath!).existsSync()) ...[
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.file(
                  File(rep.rutaFotoPath!),
                  height: 130,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildBarraProporcional(int porcentaje, bool isDark) {
    final int flexLleno = porcentaje.clamp(0, 100);
    final int flexVacio = 100 - flexLleno;
    final Color colorLleno =
        flexLleno >= 80 ? const Color(0xFF15803D) : const Color(0xFFEA580C);
    final Color colorFondo =
        isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0);

    return Container(
      height: 10,
      width: double.infinity,
      decoration: BoxDecoration(
        color: colorFondo,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Row(
          children: [
            if (flexLleno > 0)
              Expanded(
                flex: flexLleno,
                child: Container(color: colorLleno),
              ),
            if (flexVacio > 0)
              Expanded(
                flex: flexVacio,
                child: Container(color: colorFondo),
              ),
          ],
        ),
      ),
    );
  }
}
