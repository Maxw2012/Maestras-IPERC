import 'package:flutter/material.dart';
import 'package:flutter_prueba/controllers/dispositivo_ubicacion_controller.dart';
import 'package:flutter_prueba/controllers/dispositivo_controller.dart';
// import 'package:flutter_prueba/controllers/ubicacion_controller.dart';
import 'package:flutter_prueba/controllers/usuario_controller.dart';
import 'package:flutter_prueba/core/utils/excel_exporter.dart';
import 'package:flutter_prueba/widgets/responsive_filter_bar.dart';
import 'package:flutter_prueba/widgets/responsive_data_table.dart';
import 'package:provider/provider.dart';
import 'dispositivo_ubicacion_form_view.dart';

class DispositivoUbicacionListView extends StatefulWidget {
  const DispositivoUbicacionListView({super.key});

  @override
  State<DispositivoUbicacionListView> createState() =>
      _DispositivoUbicacionListViewState();
}

class _DispositivoUbicacionListViewState
    extends State<DispositivoUbicacionListView> {
  int? _estadoFiltro = 1; // Activo por defecto
  int? _ubicacionSeleccionada;
  String _macBusqueda = '';
  final TextEditingController _macController = TextEditingController();

  String _formatearFechaSinHora(String? fechaStr) {
    if (fechaStr == null || fechaStr.isEmpty || fechaStr == '-') return '-';

    try {
      // Parsear formato del API: "5/21/2025 1:49:54 AM" -> "dd/MM/yyyy"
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
      // Parsear formato del API: "5/21/2025 1:49:54 AM" -> "dd/MM/yyyy HH:mm:ss"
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
      context
          .read<DispositivoUbicacionController>()
          .listar(inEstado: _estadoFiltro);
      context.read<DispositivoController>().listar();
      // context.read<UbicacionController>().listar();
    });
  }

  @override
  void dispose() {
    _macController.dispose();
    super.dispose();
  }

  void _buscar() {
    final controller = context.read<DispositivoUbicacionController>();
    controller.listar(inEstado: _estadoFiltro);
  }

  Future<void> _exportarExcel() async {
    final controller = context.read<DispositivoUbicacionController>();
    final dispositivoController = context.read<DispositivoController>();
    // final ubicacionController = context.read<UbicacionController>();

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
        'Ubicación',
        'Fecha Inicio',
        'Fecha Final',
        'Estado',
        'Usuario Registro',
        'Fecha Registro',
        'Usuario Modificación',
        'Fecha Modificación'
      ];

      List<List<dynamic>> rows = controller.items.map((item) {
        String dispositivoNombre = '-';
        try {
          final dispositivo = dispositivoController.dispositivos.firstWhere(
            (d) => d.inDispositivo == item.inDispositivo,
          );
          dispositivoNombre = '${dispositivo.vcMarca} - ${dispositivo.vcMAC}';
        } catch (e) {}

        String ubicacionNombre = '-';
        /*
        try {
          final ubicacion = ubicacionController.ubicaciones.firstWhere(
            (u) => u.inUbicacion == item.inUbicacion,
          );
          ubicacionNombre = ubicacion.vcUbicacion;
        } catch (e) {}
        */

        return [
          item.inDispositivoUbicacion?.toString() ?? '-',
          dispositivoNombre,
          ubicacionNombre,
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
          ExcelExporter.generateFileNameWithDate('Dispositivo_Ubicacion');

      String? result = await ExcelExporter.exportToExcel(
        fileName: fileName,
        sheetName: 'DispositivoUbicacion',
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
    final ubicacionesDisponibles = <dynamic>[];
    // context.watch<UbicacionController>().ubicaciones;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dispositivo-Ubicación',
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
                      flex: 2,
                      child: TextField(
                        controller: _macController,
                        decoration: InputDecoration(
                          labelText: 'Buscar por MAC',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8)),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 12),
                          suffixIcon: _macBusqueda.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear),
                                  onPressed: () {
                                    _macController.clear();
                                    setState(() => _macBusqueda = '');
                                  },
                                )
                              : null,
                        ),
                        onChanged: (value) =>
                            setState(() => _macBusqueda = value.trim()),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: DropdownButtonFormField<int?>(
                        value: _ubicacionSeleccionada,
                        isExpanded: true,
                        decoration: InputDecoration(
                          labelText: 'Ubicación',
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8)),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 12),
                        ),
                        items: [
                          const DropdownMenuItem<int?>(
                            value: null,
                            child: Text('Todas'),
                          ),
                          ...ubicacionesDisponibles.map(
                            (u) => DropdownMenuItem<int?>(
                              value: u.inUbicacion,
                              child: Text(
                                u.vcUbicacion,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ],
                        onChanged: (value) =>
                            setState(() => _ubicacionSeleccionada = value),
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
                              const DispositivoUbicacionFormView(),
                        );
                        if (result == true && mounted) {
                          context
                              .read<DispositivoUbicacionController>()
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
            child: Consumer2<DispositivoUbicacionController,
                DispositivoController>(
              builder: (context, controller, dispositivoController, child) {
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

                final itemsFiltrados = controller.items.where((item) {
                  if (_macBusqueda.isNotEmpty) {
                    String mac = '';
                    String marca = '';
                    try {
                      final d = dispositivoController.dispositivos.firstWhere(
                        (d) => d.inDispositivo == item.inDispositivo,
                      );
                      mac = d.vcMAC.toLowerCase();
                      marca = d.vcMarca.toLowerCase();
                    } catch (_) {}
                    final query = _macBusqueda.toLowerCase();
                    if (!mac.contains(query) && !marca.contains(query)) {
                      return false;
                    }
                  }
                  if (_ubicacionSeleccionada != null &&
                      item.inUbicacion != _ubicacionSeleccionada) {
                    return false;
                  }
                  return true;
                }).toList();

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
                          label: Text('Ubicación',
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
                      // Buscar nombre del dispositivo
                      String dispositivoNombre = '-';
                      try {
                        final dispositivo =
                            dispositivoController.dispositivos.firstWhere(
                          (d) => d.inDispositivo == item.inDispositivo,
                        );
                        dispositivoNombre =
                            '${dispositivo.vcMarca} - ${dispositivo.vcMAC}';
                      } catch (e) {
                        // No encontrado
                      }

                      // Buscar nombre de la ubicación
                      String ubicacionNombre = '-';
                      /*
                      try {
                        final ubicacion =
                            ubicacionController.ubicaciones.firstWhere(
                          (u) => u.inUbicacion == item.inUbicacion,
                        );
                        ubicacionNombre = ubicacion.vcUbicacion;
                      } catch (e) {
                        // No encontrado
                      }
                      */

                      return DataRow(
                        cells: [
                          DataCell(
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () async {
                                final result = await showDialog<bool>(
                                  context: context,
                                  builder: (context) =>
                                      DispositivoUbicacionFormView(item: item),
                                );
                                if (result == true && mounted) {
                                  controller.listar();
                                }
                              },
                            ),
                          ),
                          DataCell(SelectableText(
                              item.inDispositivoUbicacion?.toString() ?? '-')),
                          DataCell(SelectableText(dispositivoNombre)),
                          DataCell(SelectableText(ubicacionNombre)),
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
