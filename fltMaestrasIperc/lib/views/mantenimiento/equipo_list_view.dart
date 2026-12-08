import 'package:flutter/material.dart';
import 'package:flutter_prueba/controllers/equipo_controller.dart';
import 'package:flutter_prueba/controllers/usuario_controller.dart';
import 'package:flutter_prueba/core/utils/excel_exporter.dart';
import 'package:flutter_prueba/widgets/responsive_filter_bar.dart';
import 'package:flutter_prueba/widgets/responsive_data_table.dart';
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

    final dt = DateTime.tryParse(fechaStr);
    if (dt != null) {
      final day = dt.day.toString().padLeft(2, '0');
      final month = dt.month.toString().padLeft(2, '0');
      final year = dt.year.toString();
      final hour = dt.hour.toString().padLeft(2, '0');
      final minute = dt.minute.toString().padLeft(2, '0');
      return '$day/$month/$year $hour:$minute';
    }

    try {
      final parts = fechaStr.split(' ');
      if (parts.length >= 2) {
        final dateParts = parts[0].split('/');
        if (dateParts.length == 3) {
          final day = dateParts[1].padLeft(2, '0');
          final month = dateParts[0].padLeft(2, '0');
          final year = dateParts[2];
          final timeParts = parts[1].split(':');
          final hour = timeParts[0].padLeft(2, '0');
          final minute =
              timeParts.length > 1 ? timeParts[1].padLeft(2, '0') : '00';
          return '$day/$month/$year $hour:$minute';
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
        'Activo Fijo',
        'Identificación',
        'Código Activo Fijo',
        'Marca',
        'Modelo',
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
          equipo.vcFamilia ?? equipo.inFamilia.toString(),
          equipo.vcActivoFijo,
          equipo.vcIdentificacion,
          equipo.vcCodigoActivoFijo ?? '-',
          equipo.vcMarca ?? '-',
          equipo.vcModelo ?? '-',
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
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final usuarioController = context.watch<UsuarioController>();
    final sesion = usuarioController.sesion;
    final nombreUsuario = sesion != null
        ? '${sesion.vcPrimerNombre} ${sesion.vcApellidoPaterno}'.trim()
        : 'Usuario';

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mantenimiento de Equipos',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue.shade700,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Center(
              child: Row(
                children: [
                  const Icon(Icons.person, color: Colors.white, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    nombreUsuario,
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: ResponsiveFilterPanel(
              child: ResponsiveFilterBar(
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: 'Buscar por nombre o código de equipo...',
                          prefixIcon: const Icon(Icons.search),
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
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade700,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton.icon(
                      onPressed: () async {
                        final result = await showDialog<bool>(
                          context: context,
                          builder: (context) => const EquipoFormView(),
                        );
                        if (result == true && mounted) {
                          context.read<EquipoController>().listar();
                        }
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Nuevo'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton.icon(
                      onPressed: _exportarExcel,
                      icon: const Icon(Icons.file_download),
                      label: const Text('Exportar Excel'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange.shade700,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: Consumer<EquipoController>(
              builder: (context, controller, child) {
                if (controller.cargando) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (controller.error != null) {
                  return Center(
                    child: Text(
                      'Error: ${controller.error}',
                      style: const TextStyle(color: Colors.red),
                    ),
                  );
                }

                final equiposFiltrados = controller.equipos;

                if (equiposFiltrados.isEmpty) {
                  return const Center(
                    child: Text('No hay equipos registrados'),
                  );
                }

                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: ResponsiveDataTable(
                    headingRowColor: MaterialStateProperty.all(
                      Colors.blue.shade50,
                    ),
                    columns: const [
                      DataColumn(label: Text('Acciones')),
                      DataColumn(label: Text('Familia')),
                      DataColumn(label: Text('Marca')),
                      DataColumn(label: Text('Modelo')),
                      DataColumn(label: Text('Activo Fijo')),
                      DataColumn(label: Text('Identificación')),
                      DataColumn(label: Text('Código')),
                      DataColumn(label: Text('Serie')),
                      DataColumn(label: Text('Usuario Crea')),
                      DataColumn(label: Text('Fecha Creación')),
                      DataColumn(label: Text('Usuario Modifica')),
                      DataColumn(label: Text('Fecha Modificación')),
                      DataColumn(label: Text('ID')),
                    ],
                    rows: equiposFiltrados.map((equipo) {
                      return DataRow(
                        cells: [
                          DataCell(
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit, size: 20),
                                  onPressed: () async {
                                    final result = await showDialog<bool>(
                                      context: context,
                                      builder: (context) => EquipoFormView(
                                        equipo: equipo,
                                      ),
                                    );
                                    if (result == true && mounted) {
                                      context.read<EquipoController>().listar();
                                    }
                                  },
                                  tooltip: 'Editar',
                                  color: Colors.blue,
                                ),
                              ],
                            ),
                          ),
                          DataCell(SelectableText(
                              equipo.vcFamilia ?? equipo.inFamilia.toString())),
                              DataCell(SelectableText(equipo.vcMarca ?? '-')),
                          DataCell(SelectableText(equipo.vcModelo ?? '-')),
                          DataCell(SelectableText(equipo.vcActivoFijo)),
                          DataCell(SelectableText(equipo.vcIdentificacion)),
                          DataCell(
                              SelectableText(equipo.vcCodigoActivoFijo ?? '-')),
                          
                          DataCell(SelectableText(equipo.vcSerie ?? '-')),
                          DataCell(SelectableText(equipo.vcCrea ?? '-')),
                          DataCell(
                            SelectableText(
                                _formatearFechaConHora(equipo.dtCreacion)),
                          ),
                          DataCell(SelectableText(equipo.vcModifica ?? '-')),
                          DataCell(
                            SelectableText(
                                _formatearFechaConHora(equipo.dtModificacion)),
                          ),
                          DataCell(SelectableText(
                              equipo.inActivoFijo?.toString() ?? '')),
                        ],
                      );
                    }).toList(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
