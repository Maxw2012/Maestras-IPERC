import 'package:flutter/material.dart';
import 'package:flutter_prueba/controllers/familia_controller.dart';
import 'package:flutter_prueba/controllers/usuario_controller.dart';
import 'package:flutter_prueba/core/utils/excel_exporter.dart';
import 'package:flutter_prueba/widgets/responsive_filter_bar.dart';
import 'package:flutter_prueba/widgets/responsive_data_table.dart';
import 'package:provider/provider.dart';
import 'familia_form_view.dart';

class FamiliaListView extends StatefulWidget {
  const FamiliaListView({super.key});

  @override
  State<FamiliaListView> createState() => _FamiliaListViewState();
}

class _FamiliaListViewState extends State<FamiliaListView> {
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
      context.read<FamiliaController>().listar();
    });
  }

  void _buscar() {
    final controller = context.read<FamiliaController>();
    controller.listar(vcBuscar: _searchController.text);
  }

  Future<void> _exportarExcel() async {
    final controller = context.read<FamiliaController>();

    if (controller.familias.isEmpty) {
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
        'Clase',
        'Subclase',
        'Familia',
        'Codigo Familia',
        'Usuario Crea',
        'Fecha Creacion',
        'Usuario Modifica',
        'Fecha Modificación',
      ];

      List<List<dynamic>> rows = controller.familias.map((familia) {
        return [
          familia.inFamilia?.toString() ?? '',
          familia.vcClase ?? familia.inClase.toString(),
          familia.vcSubclase ?? familia.inSubclase.toString(),
          familia.vcFamilia,
          familia.vcCodigoFamilia,
          familia.vcCrea ?? '-',
          _formatearFechaConHora(familia.dtCreacion),
          familia.vcModifica ?? '-',
          _formatearFechaConHora(familia.dtFechaModificacion),
        ];
      }).toList();

      String fileName = ExcelExporter.generateFileNameWithDate('Familias');

      String? result = await ExcelExporter.exportToExcel(
        fileName: fileName,
        sheetName: 'Familias',
        headers: headers,
        rows: rows,
      );

      if (result != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Excel exportado exitosamente: $fileName.xlsx'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 3),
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
          'Mantenimiento de Familias',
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
                          hintText: 'Buscar por nombre de familia...',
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
                          builder: (context) => const FamiliaFormView(),
                        );
                        if (result == true && mounted) {
                          context.read<FamiliaController>().listar();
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
            child: Consumer<FamiliaController>(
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

                final familiasFiltradas = controller.familias;

                if (familiasFiltradas.isEmpty) {
                  return const Center(
                    child: Text('No hay familias registradas'),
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
                      DataColumn(label: Text('ID')),
                      DataColumn(label: Text('Clase')),
                      DataColumn(label: Text('Subclase')),
                      DataColumn(label: Text('Familia')),
                      DataColumn(label: Text('Codigo Familia')),
                      DataColumn(label: Text('Usuario Crea')),
                      DataColumn(label: Text('Fecha Creacion')),
                      DataColumn(label: Text('Usuario Modifica')),
                      DataColumn(label: Text('Fecha Modificación')),
                    ],
                    rows: familiasFiltradas.map((familia) {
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
                                      builder: (context) => FamiliaFormView(
                                        familia: familia,
                                      ),
                                    );
                                    if (result == true && mounted) {
                                      context.read<FamiliaController>().listar();
                                    }
                                  },
                                  tooltip: 'Editar',
                                  color: Colors.blue,
                                ),
                              ],
                            ),
                          ),
                          DataCell(SelectableText(
                              familia.inFamilia?.toString() ?? '')),
                          DataCell(SelectableText(
                              familia.vcClase ?? familia.inClase.toString())),
                          DataCell(SelectableText(
                              familia.vcSubclase ?? familia.inSubclase.toString())),
                          DataCell(SelectableText(familia.vcFamilia)),
                          DataCell(SelectableText(familia.vcCodigoFamilia ?? '-')),
                          DataCell(
                            SelectableText(familia.vcCrea ?? '-'),
                          ),
                          DataCell(
                            SelectableText(
                                _formatearFechaConHora(familia.dtCreacion)),
                          ),
                          DataCell(
                            SelectableText(
                                familia.vcModifica ?? '-'),
                          ),
                          DataCell(
                            SelectableText(_formatearFechaConHora(
                                familia.dtFechaModificacion)),
                          ),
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
