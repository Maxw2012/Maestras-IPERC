import 'package:flutter/material.dart';
import 'package:flutter_prueba/controllers/dispositivo_controller.dart';
import 'package:flutter_prueba/controllers/usuario_controller.dart';
import 'package:flutter_prueba/core/utils/excel_exporter.dart';
import 'package:flutter_prueba/widgets/responsive_filter_bar.dart';
import 'package:flutter_prueba/widgets/responsive_data_table.dart';
import 'package:provider/provider.dart';
import 'dispositivo_form_view.dart';

class DispositivoListView extends StatefulWidget {
  const DispositivoListView({super.key});

  @override
  State<DispositivoListView> createState() => _DispositivoListViewState();
}

class _DispositivoListViewState extends State<DispositivoListView> {
  final TextEditingController _searchController = TextEditingController();
  int? _estadoFiltro = null;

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
      context.read<DispositivoController>().listar();
    });
  }

  void _buscar() {
    final controller = context.read<DispositivoController>();
    controller.listar(vcBuscar: _searchController.text);
  }

  Future<void> _exportarExcel() async {
    final controller = context.read<DispositivoController>();

    if (controller.dispositivos.isEmpty) {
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
        'Dispositivo',
        'Marca',
        'MAC',
        'Estado',
        'Usuario Registro',
        'Fecha Registro',
        'Usuario Modificación',
        'Fecha Modificación'
      ];

      List<List<dynamic>> rows = controller.dispositivos.map((dispositivo) {
        return [
          dispositivo.inDispositivo?.toString() ?? '',
          dispositivo.vcDispositivo,
          dispositivo.vcMarca,
          dispositivo.vcMAC,
          dispositivo.inEstado == 1 ? 'Activo' : 'Inactivo',
          dispositivo.vcUsuarioRegistro ?? '-',
          _formatearFechaConHora(dispositivo.dtFechaRegistro),
          dispositivo.vcUsuarioModificacion ?? '-',
          _formatearFechaConHora(dispositivo.dtFechaModificacion),
        ];
      }).toList();

      String fileName = ExcelExporter.generateFileNameWithDate('Dispositivos');

      String? result = await ExcelExporter.exportToExcel(
        fileName: fileName,
        sheetName: 'Dispositivos',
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

  Future<void> _confirmarEliminar(int inDispositivo) async {
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar eliminación'),
        content: const Text(
            '¿Está seguro que desea eliminar este dispositivo? Esta acción cambiará su estado a Inactivo.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmado != true || !mounted) return;

    final controller = context.read<DispositivoController>();
    final usuarioActual = context.read<UsuarioController>().sesion!.vcUsuario;

    final ok = await controller.eliminar(inDispositivo, usuarioActual);

    if (!mounted) return;

    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Dispositivo eliminado correctamente'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(controller.error ?? 'No se pudo eliminar el dispositivo'),
          backgroundColor: Colors.red,
        ),
      );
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
          'Mantenimiento de Dispositivos',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.orange.shade700,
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
                          hintText: 'Buscar por nombre, marca o MAC...',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8)),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                        ),
                        onSubmitted: (_) => _buscar(),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 1,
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
                              value: null, child: Text('Todos')),
                          DropdownMenuItem<int?>(
                              value: 1, child: Text('Activo')),
                          DropdownMenuItem<int?>(
                              value: 0, child: Text('Inactivo')),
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
                        backgroundColor: Colors.orange.shade700,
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
                          builder: (context) => const DispositivoFormView(),
                        );
                        if (result == true && mounted) {
                          context.read<DispositivoController>().listar();
                        }
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Nuevo'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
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
            ),
          ),
          Expanded(
            child: Consumer<DispositivoController>(
              builder: (context, controller, child) {
                if (controller.cargando) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (controller.error != null) {
                  return Center(
                      child: Text('Error: ${controller.error}',
                          style: const TextStyle(color: Colors.red)));
                }

                if (controller.dispositivos.isEmpty) {
                  return const Center(
                      child: Text('No hay dispositivos registrados'));
                }

                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: ResponsiveDataTable(
                    headingRowColor:
                        MaterialStateProperty.all(Colors.orange.shade50),
                    columns: const [
                      DataColumn(label: Text('Acciones')),
                      DataColumn(label: Text('ID')),
                      DataColumn(label: Text('Dispositivo')),
                      DataColumn(label: Text('Marca')),
                      DataColumn(label: Text('MAC')),
                      DataColumn(label: Text('Estado')),
                      DataColumn(label: Text('Usuario Registro')),
                      DataColumn(label: Text('Fecha Registro')),
                      DataColumn(label: Text('Usuario Modificación')),
                      DataColumn(label: Text('Fecha Modificación')),
                    ],
                    rows: (() {
                      final dispositivosFiltrados = _estadoFiltro == null
                          ? controller.dispositivos
                          : controller.dispositivos
                              .where((d) => d.inEstado == _estadoFiltro)
                              .toList();
                      return dispositivosFiltrados.map((dispositivo) {
                        return DataRow(cells: [
                          DataCell(
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit, size: 20),
                                  onPressed: () async {
                                    final result = await showDialog<bool>(
                                      context: context,
                                      builder: (context) => DispositivoFormView(
                                        dispositivo: dispositivo,
                                      ),
                                    );
                                    if (result == true && mounted) {
                                      context
                                          .read<DispositivoController>()
                                          .listar();
                                    }
                                  },
                                  tooltip: 'Editar',
                                  color: Colors.blue,
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, size: 20),
                                  onPressed: () => _confirmarEliminar(
                                      dispositivo.inDispositivo!),
                                  tooltip: 'Eliminar',
                                  color: Colors.red,
                                ),
                              ],
                            ),
                          ),
                          DataCell(SelectableText(
                              dispositivo.inDispositivo?.toString() ?? '')),
                          DataCell(SelectableText(dispositivo.vcDispositivo)),
                          DataCell(SelectableText(dispositivo.vcMarca)),
                          DataCell(SelectableText(dispositivo.vcMAC)),
                          DataCell(
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                color: dispositivo.inEstado == 1
                                    ? Colors.green.shade100
                                    : Colors.red.shade100,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                dispositivo.inEstado == 1
                                    ? 'Activo'
                                    : 'Inactivo',
                                style: TextStyle(
                                  color: dispositivo.inEstado == 1
                                      ? Colors.green.shade900
                                      : Colors.red.shade900,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          DataCell(SelectableText(
                              dispositivo.vcUsuarioRegistro ?? '-')),
                          DataCell(
                            SelectableText(_formatearFechaConHora(
                                dispositivo.dtFechaRegistro)),
                          ),
                          DataCell(SelectableText(
                              dispositivo.vcUsuarioModificacion ?? '-')),
                          DataCell(
                            SelectableText(_formatearFechaConHora(
                                dispositivo.dtFechaModificacion)),
                          ),
                        ]);
                      }).toList();
                    })(),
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