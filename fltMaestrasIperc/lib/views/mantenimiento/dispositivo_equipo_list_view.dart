import 'package:flutter/material.dart';
import 'package:flutter_prueba/controllers/dispositivo_equipo_controller.dart';
import 'package:flutter_prueba/controllers/usuario_controller.dart';
import 'package:flutter_prueba/core/utils/excel_exporter.dart';
import 'package:flutter_prueba/widgets/responsive_filter_bar.dart';
import 'package:flutter_prueba/widgets/responsive_data_table.dart';
import 'package:provider/provider.dart';
import 'dispositivo_equipo_form_view.dart';

class DispositivoEquipoListView extends StatefulWidget {
  const DispositivoEquipoListView({super.key});

  @override
  State<DispositivoEquipoListView> createState() =>
      _DispositivoEquipoListViewState();
}

class _DispositivoEquipoListViewState
    extends State<DispositivoEquipoListView> {
  int? _estadoFiltro = null; // Activo por defecto
  final TextEditingController _searchController = TextEditingController();
  String _busqueda = '';

  String _formatearFechaSinHora(String? fechaStr) {
    if (fechaStr == null || fechaStr.isEmpty || fechaStr == '-') return '-';

    try {
      // Intenta ISO 8601 primero (lo que devuelve .NET por defecto)
      final dt = DateTime.tryParse(fechaStr);
      if (dt != null) {
        return '${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year}';
      }

      // Fallback formato "5/21/2025 1:49:54 AM"
      final parts = fechaStr.split(' ');
      if (parts.isNotEmpty) {
        final dateParts = parts[0].split('/');
        if (dateParts.length == 3) {
          final day = dateParts[1].padLeft(2, '0');
          final month = dateParts[0].padLeft(2, '0');
          final year = dateParts[2];
          return '$day/$month/$year';
        }
      }
    } catch (e) {
      // Si falla, retornar la cadena original
    }

    return fechaStr;
  }

  String _formatearFechaConHora(String? fechaStr) {
    if (fechaStr == null || fechaStr.isEmpty || fechaStr == '-') return '-';

    try {
      final dt = DateTime.tryParse(fechaStr);
      if (dt != null) {
        final day = dt.day.toString().padLeft(2, '0');
        final month = dt.month.toString().padLeft(2, '0');
        final year = dt.year;
        final hora = dt.hour.toString().padLeft(2, '0');
        final minuto = dt.minute.toString().padLeft(2, '0');
        return '$day/$month/$year $hora:$minuto';
      }

      // Fallback formato "5/21/2025 1:49:54 AM"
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
      context.read<DispositivoEquipoController>().listar();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _buscar() {
    final controller = context.read<DispositivoEquipoController>();
    controller.listar(vcBuscar: _searchController.text);
  }

  Future<void> _confirmarEliminar(int inDispositivoEquipo) async {
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar eliminación'),
        content: const Text(
            '¿Está seguro que desea eliminar esta asignación? El registro quedará inactivo y se le asignará una fecha final.'),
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

    final controller = context.read<DispositivoEquipoController>();
    final usuarioActual = context.read<UsuarioController>().sesion!.vcUsuario;

    final ok = await controller.eliminar(inDispositivoEquipo, usuarioActual);

    if (!mounted) return;

    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Asignación eliminada correctamente'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              controller.error ?? 'No se pudo eliminar la asignación'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _exportarExcel() async {
    final controller = context.read<DispositivoEquipoController>();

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
        'Dispositivo',
        'MAC',
        'Equipo',
        'Identificación Equipo',
        'Código Equipo',
        'Fecha Inicio',
        'Fecha Final',
        'Estado',
        'Usuario Registro',
        'Fecha Registro',
        'Usuario Modificación',
        'Fecha Modificación'
      ];

      List<List<dynamic>> rows = controller.items.map((item) {
        return [
          item.inDispositivoEquipo?.toString() ?? '-',
          item.vcDispositivo ?? '-',
          item.vcMAC ?? '-',
          item.vcActivoFijo ?? '-',
          item.vcIdentificacion ?? '-',
          item.vcCodigoActivoFijo ?? '-',
          _formatearFechaSinHora(item.dtFechaInicio),
          _formatearFechaSinHora(item.dtFechaFinal),
          item.inEstado == 1 ? 'Activo' : 'Inactivo',
          item.vcUsuarioRegistro ?? '-',
          _formatearFechaConHora(item.dtFechaRegistro),
          item.vcUsuarioModificacion ?? '-',
          _formatearFechaConHora(item.dtFechaModificacion),
        ];
      }).toList();

      String fileName =
          ExcelExporter.generateFileNameWithDate('Dispositivo_Equipo');

      String? result = await ExcelExporter.exportToExcel(
        fileName: fileName,
        sheetName: 'DispositivoEquipo',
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
          'Dispositivo-Equipo',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.purple.shade700,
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
                      flex: 3,
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          labelText:
                              'Buscar por dispositivo, MAC o equipo',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8)),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 12),
                          suffixIcon: _busqueda.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() => _busqueda = '');
                                    _buscar();
                                  },
                                )
                              : null,
                        ),
                        onChanged: (value) =>
                            setState(() => _busqueda = value.trim()),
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
                              horizontal: 12, vertical: 12),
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
                        backgroundColor: Colors.purple.shade700,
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
                          builder: (context) =>
                              const DispositivoEquipoFormView(),
                        );
                        if (result == true && mounted) {
                          context
                              .read<DispositivoEquipoController>()
                              .listar();
                        }
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Nuevo'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple.shade700,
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
            child: Consumer<DispositivoEquipoController>(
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

                final itemsFiltrados = _estadoFiltro == null
                    ? controller.items
                    : controller.items
                        .where((item) => item.inEstado == _estadoFiltro)
                        .toList();

                if (itemsFiltrados.isEmpty) {
                  return const Center(child: Text('No hay registros'));
                }

                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: ResponsiveDataTable(
                    headingRowColor:
                        MaterialStateProperty.all(Colors.purple.shade50),
                    columns: const [
                      DataColumn(
                          label: Text('Acciones',
                              style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(
                          label: Text('ID',
                              style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(
                          label: Text('Dispositivo',
                              style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(
                          label: Text('MAC',
                              style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(
                          label: Text('Equipo',
                              style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(
                          label: Text('Identificación',
                              style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(
                          label: Text('Fecha Inicio',
                              style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(
                          label: Text('Fecha Final',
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
                    rows: itemsFiltrados.map((item) {
                      return DataRow(
                        cells: [
                          DataCell(
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit,
                                      color: Colors.blue),
                                  tooltip: 'Editar',
                                  onPressed: () async {
                                    final result = await showDialog<bool>(
                                      context: context,
                                      builder: (context) =>
                                          DispositivoEquipoFormView(
                                              item: item),
                                    );
                                    if (result == true && mounted) {
                                      controller.listar();
                                    }
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete,
                                      color: Colors.red),
                                  tooltip: 'Eliminar',
                                  onPressed: item.inDispositivoEquipo != null
                                      ? () => _confirmarEliminar(
                                          item.inDispositivoEquipo!)
                                      : null,
                                ),
                              ],
                            ),
                          ),
                          DataCell(SelectableText(
                              item.inDispositivoEquipo?.toString() ?? '-')),
                          DataCell(SelectableText(item.vcDispositivo ?? '-')),
                          DataCell(SelectableText(item.vcMAC ?? '-')),
                          DataCell(SelectableText(item.vcActivoFijo ?? '-')),
                          DataCell(
                              SelectableText(item.vcIdentificacion ?? '-')),
                          DataCell(SelectableText(
                              _formatearFechaSinHora(item.dtFechaInicio))),
                          DataCell(SelectableText(
                              _formatearFechaSinHora(item.dtFechaFinal))),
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