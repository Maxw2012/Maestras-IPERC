import 'package:flutter/material.dart';
import 'package:flutter_prueba/controllers/acceso_controller.dart';
import 'package:flutter_prueba/controllers/usuario_controller.dart';
import 'package:flutter_prueba/core/utils/excel_exporter.dart';
import 'package:flutter_prueba/widgets/responsive_filter_bar.dart';
import 'package:flutter_prueba/widgets/responsive_data_table.dart';
import 'package:provider/provider.dart';
import 'acceso_form_view.dart';

class AccesoListView extends StatefulWidget {
  const AccesoListView({super.key});

  @override
  State<AccesoListView> createState() => _AccesoListViewState();
}

class _AccesoListViewState extends State<AccesoListView> {
  final TextEditingController _searchController = TextEditingController();
  int? _tipoAccesoFiltro;
  int? _estadoFiltro = 1;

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
      context.read<AccesoController>().listar();
    });
  }

  void _buscar() {
    final controller = context.read<AccesoController>();
    controller.listar(
      vcNombre:
          _searchController.text.isNotEmpty ? _searchController.text : null,
      inTipoAcceso: _tipoAccesoFiltro,
      inEstado: _estadoFiltro,
    );
  }

  String _obtenerNombreTipo(int? inTipoAcceso) {
    if (inTipoAcceso == null) return '-';
    return 'Tipo $inTipoAcceso';
  }

  Future<void> _exportarExcel() async {
    final controller = context.read<AccesoController>();

    if (controller.items.isEmpty) {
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
        'Nombre Completo',
        'Tipo Acceso',
        'Estado',
        'Usuario Registro',
        'Fecha Registro',
        'Usuario Modificación',
        'Fecha Modificación'
      ];

      List<List<dynamic>> rows = controller.items.map((item) {
        return [
          item.inAcceso?.toString() ?? '-',
          item.nombreCompletoDisplay,
          _obtenerNombreTipo(item.inTipoAcceso),
          item.inEstado == 1 ? 'Activo' : 'Inactivo',
          item.vcUsuarioRegistro ?? '-',
          _formatearFechaConHora(item.dtFechaRegistro),
          item.vcUsuarioModificacion ?? '-',
          _formatearFechaConHora(item.dtFechaModificacion),
        ];
      }).toList();

      String fileName = ExcelExporter.generateFileNameWithDate('Accesos');

      String? result = await ExcelExporter.exportToExcel(
        fileName: fileName,
        sheetName: 'Accesos',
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
          'Mantenimiento de Accesos',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.teal.shade700,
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
              child: Column(
                children: [
                  ResponsiveFilterBar(
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: TextField(
                            controller: _searchController,
                            decoration: InputDecoration(
                              hintText: 'Buscar por nombre...',
                              prefixIcon: const Icon(Icons.search),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8)),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                            ),
                            onSubmitted: (_) => _buscar(),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: DropdownButtonFormField<int?>(
                            value: _estadoFiltro,
                            decoration: InputDecoration(
                              labelText: 'Estado',
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8)),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                            ),
                            items: const [
                              DropdownMenuItem<int?>(
                                value: null,
                                child: Text('Todos'),
                              ),
                              DropdownMenuItem<int?>(
                                value: 1,
                                child: Text('Activo'),
                              ),
                              DropdownMenuItem<int?>(
                                value: 0,
                                child: Text('Inactivo'),
                              ),
                            ],
                            onChanged: (value) {
                              setState(() {
                                _estadoFiltro = value;
                              });
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton.icon(
                          onPressed: _buscar,
                          icon: const Icon(Icons.search),
                          label: const Text('Buscar'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal.shade700,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24, vertical: 16),
                          ),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton.icon(
                          onPressed: () async {
                            final result = await showDialog<bool>(
                              context: context,
                              builder: (context) => const AccesoFormView(),
                            );
                            if (result == true && mounted) {
                              context.read<AccesoController>().listar();
                            }
                          },
                          icon: const Icon(Icons.add),
                          label: const Text('Nuevo'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal.shade700,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24, vertical: 16),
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
                                horizontal: 24, vertical: 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Consumer<AccesoController>(
              builder: (context, controller, child) {
                if (controller.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (controller.error != null) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline,
                            size: 48, color: Colors.red),
                        const SizedBox(height: 16),
                        Text('Error: ${controller.error}',
                            style: const TextStyle(color: Colors.red)),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => controller.listar(),
                          child: const Text('Reintentar'),
                        ),
                      ],
                    ),
                  );
                }

                if (controller.items.isEmpty) {
                  return const Center(child: Text('No hay registros'));
                }

                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: ResponsiveDataTable(
                    headingRowColor:
                        MaterialStateProperty.all(Colors.teal.shade50),
                    columns: const [
                      DataColumn(
                          label: Text('Acciones',
                              style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(
                          label: Text('ID',
                              style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(
                          label: Text('Nombre Completo',
                              style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(
                          label: Text('Tipo Acceso',
                              style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(
                          label: Text('Estado',
                              style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(
                          label: Text('Usuario Registro',
                              style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(
                          label: Text('Fecha Registro',
                              style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(
                          label: Text('Usuario Modificación',
                              style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(
                          label: Text('Fecha Modificación',
                              style: TextStyle(fontWeight: FontWeight.bold))),
                    ],
                    rows: controller.items.map((item) {
                      return DataRow(
                        cells: [
                          DataCell(
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () async {
                                final result = await showDialog<bool>(
                                  context: context,
                                  builder: (context) =>
                                      AccesoFormView(item: item),
                                );
                                if (result == true && mounted) {
                                  controller.listar();
                                }
                              },
                            ),
                          ),
                          DataCell(
                              SelectableText(item.inAcceso?.toString() ?? '-')),
                          DataCell(SelectableText(item.nombreCompletoDisplay)),
                          DataCell(SelectableText(
                              _obtenerNombreTipo(item.inTipoAcceso))),
                          DataCell(
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: item.inEstado == 1
                                    ? Colors.green
                                    : Colors.red,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                item.inEstado == 1 ? 'Activo' : 'Inactivo',
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 12),
                              ),
                            ),
                          ),
                          DataCell(
                              SelectableText(item.vcUsuarioRegistro ?? '-')),
                          DataCell(SelectableText(
                              _formatearFechaConHora(item.dtFechaRegistro))),
                          DataCell(SelectableText(
                              item.vcUsuarioModificacion ?? '-')),
                          DataCell(SelectableText(_formatearFechaConHora(
                              item.dtFechaModificacion))),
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
}
