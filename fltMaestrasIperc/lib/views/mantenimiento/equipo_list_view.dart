import 'package:flutter/material.dart';
import 'package:flutter_prueba/controllers/equipo_controller.dart';
import 'package:flutter_prueba/core/utils/excel_exporter.dart';
import 'package:flutter_prueba/widgets/responsive_data_table.dart';
import 'package:flutter_prueba/widgets/responsive_filter_bar.dart';
import 'package:provider/provider.dart';
import 'equipo_form_view.dart';

class EquipoListView extends StatefulWidget {
  const EquipoListView({super.key});

  @override
  State<EquipoListView> createState() => _EquipoListViewState();
}

class _EquipoListViewState extends State<EquipoListView> {
  final TextEditingController _searchController = TextEditingController();

  String _formatearFechaConHora(String? fechaStr) {
    if (fechaStr == null || fechaStr.isEmpty || fechaStr == '-') return '-';

    try {
      final parts = fechaStr.split(' ');
      if (parts.length >= 3) {
        final dateParts = parts[0].split('/');
        if (dateParts.length == 3) {
          final day = dateParts[1].padLeft(2, '0');
          final month = dateParts[0].padLeft(2, '0');
          final year = dateParts[2];
          final hora = parts[1];
          final ampm = parts[2];
          return '$day/$month/$year $hora $ampm';
        }
      }
    } catch (e) {
      // Si falla, retornar la cadena original
    }

    return fechaStr;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EquipoController>().listar();
    });
  }

  void _buscar() {
    final controller = context.read<EquipoController>();
    controller.listar(vcBuscar: _searchController.text);
  }

  Future<void> _exportarExcel() async {
    final controller = context.read<EquipoController>();

    if (controller.equipos.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No hay datos para exportar'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    try {
      List<String> headers = [
        'ID',
        'Familia',
        'Equipo',
        'Identificación',
        'Código Activo Fijo',
        'Serie',
        'Estado',
        'Usuario Crea',
        'Fecha Creación',
        'Usuario Modifica',
        'Fecha Modificación',
      ];

      List<List<dynamic>> rows = controller.equipos.map((equipo) {
        return [
          equipo.inActivoFijo?.toString() ?? '',
          equipo.inFamilia,
          equipo.vcActivoFijo,
          equipo.vcIdentificacion,
          equipo.vcCodigoActivoFijo,
          equipo.vcSerie ?? '-',
          equipo.inEstado?.toString() ?? '-',
          equipo.vcCrea ?? '-',
          _formatearFechaConHora(equipo.dtCreacion),
          equipo.vcModifica ?? '-',
          _formatearFechaConHora(equipo.dtModificacion),
        ];
      }).toList();

      String fileName = ExcelExporter.generateFileNameWithDate('Equipos');

      String? result = await ExcelExporter.exportToExcel(
        fileName: fileName,
        sheetName: 'Equipos',
        headers: headers,
        rows: rows,
      );

      if (result != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Excel exportado exitosamente: $fileName.xlsx'),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 3),
          ),
        );
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Error al exportar el archivo'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al exportar: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<EquipoController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Equipos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.file_download),
            tooltip: 'Exportar a Excel',
            onPressed: _exportarExcel,
          ),
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Nuevo Equipo',
            onPressed: () async {
              final result = await showDialog<bool>(
                context: context,
                builder: (_) => const EquipoFormView(),
              );
              if (result == true && mounted) {
                _buscar();
              }
            },
          ),
        ],
      ),
      body: Column(
        children: [
          ResponsiveFilterBar(
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      labelText: 'Buscar equipo',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    onSubmitted: (_) => _buscar(),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: _buscar,
                  icon: const Icon(Icons.search),
                  label: const Text('Buscar'),
                ),
              ],
            ),
          ),
          Expanded(
            child: controller.cargando
                ? const Center(child: CircularProgressIndicator())
                : controller.equipos.isEmpty
                    ? const Center(child: Text('No se encontraron equipos'))
                    : ResponsiveDataTable(
                        columns: const [
                          DataColumn(label: Text('ID')),
                          DataColumn(label: Text('Familia')),
                          DataColumn(label: Text('Equipo')),
                          DataColumn(label: Text('Identificación')),
                          DataColumn(label: Text('Código')),
                          DataColumn(label: Text('Serie')),
                          DataColumn(label: Text('Acciones')),
                        ],
                        rows: controller.equipos.map((equipo) {
                          return DataRow(
                            cells: [
                              DataCell(
                                  Text(equipo.inActivoFijo?.toString() ?? '')),
                              DataCell(Text(equipo.inFamilia.toString())),
                              DataCell(Text(equipo.vcActivoFijo)),
                              DataCell(Text(equipo.vcIdentificacion)),
                              DataCell(Text(equipo.vcCodigoActivoFijo)),
                              DataCell(Text(equipo.vcSerie ?? '-')),
                              DataCell(
                                IconButton(
                                  icon: const Icon(Icons.edit,
                                      color: Colors.blue),
                                  tooltip: 'Editar',
                                  onPressed: () async {
                                    final result = await showDialog<bool>(
                                      context: context,
                                      builder: (_) =>
                                          EquipoFormView(equipo: equipo),
                                    );
                                    if (result == true && mounted) {
                                      _buscar();
                                    }
                                  },
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
          ),
        ],
      ),
    );
  }
}
