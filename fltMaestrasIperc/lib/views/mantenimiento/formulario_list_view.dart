import 'package:flutter/material.dart';
import 'package:flutter_prueba/controllers/formulario_controller.dart';
import 'package:flutter_prueba/controllers/usuario_controller.dart';
import 'package:flutter_prueba/core/utils/excel_exporter.dart';
import 'package:flutter_prueba/widgets/responsive_data_table.dart';
import 'package:flutter_prueba/widgets/responsive_filter_bar.dart';
import 'package:provider/provider.dart';

class FormularioListView extends StatefulWidget {
  const FormularioListView({super.key});

  @override
  State<FormularioListView> createState() => _FormularioListViewState();
}

class _FormularioListViewState extends State<FormularioListView> {
  final TextEditingController _operadorController = TextEditingController();
  final TextEditingController _supervisorController = TextEditingController();
  final TextEditingController _estadoController = TextEditingController();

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
      context.read<FormularioController>().listar();
    });
  }

  void _buscar() {
    context.read<FormularioController>().listar(
          vcOperador: _operadorController.text.trim(),
          vcSupervisor: _supervisorController.text.trim(),
          vcEstado: _estadoController.text.trim(),
        );
  }

  Future<void> _exportarExcel() async {
    final controller = context.read<FormularioController>();

    if (controller.formularios.isEmpty) {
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
        'Código Formulario',
        'Operador',
        'Supervisor',
        'Equipo',
        'Estado',
        'Fecha Registro',
        'Fecha Aprobación',
        'Fecha Confirmación',
        'Fecha Finalización',
        'Motivo Eliminación',
        'Usuario Registro',
      ];

      List<List<dynamic>> rows = controller.formularios.map((f) {
        return [
          f.inFormulario.toString(),
          f.vcCodigoFormulario,
          f.operador,
          f.supervisor,
          f.vcActivoFijo,
          f.vcEstado,
          _formatearFechaConHora(f.dtFechaRegistro),
          _formatearFechaConHora(f.dtFechaAprobacion),
          _formatearFechaConHora(f.dtFechaConfirmacion),
          _formatearFechaConHora(f.dtFechaFinalizacion),
          f.vcMotivoEliminacion ?? '-',
          f.vcUsuarioRegistro ?? '-',
        ];
      }).toList();

      String fileName = ExcelExporter.generateFileNameWithDate('Formularios');

      String? result = await ExcelExporter.exportToExcel(
        fileName: fileName,
        sheetName: 'Formularios',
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
          'Formularios IPERC',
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
                      child: TextField(
                        controller: _operadorController,
                        decoration: InputDecoration(
                          hintText: 'Operador...',
                          prefixIcon: const Icon(Icons.person_outline),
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
                    Expanded(
                      child: TextField(
                        controller: _supervisorController,
                        decoration: InputDecoration(
                          hintText: 'Supervisor...',
                          prefixIcon: const Icon(Icons.supervisor_account),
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
                    Expanded(
                      child: TextField(
                        controller: _estadoController,
                        decoration: InputDecoration(
                          hintText: 'Estado...',
                          prefixIcon: const Icon(Icons.flag_outlined),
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
            child: Consumer<FormularioController>(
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

                if (controller.formularios.isEmpty) {
                  return const Center(
                    child: Text('No hay formularios registrados'),
                  );
                }

                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            Container(
                              width: 16,
                              height: 16,
                              decoration: BoxDecoration(
                                color: Colors.blue.shade100,
                                border: Border.all(color: Colors.blue.shade300),
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text('Realizado por el operador'),
                            const SizedBox(width: 24),
                            Container(
                              width: 16,
                              height: 16,
                              decoration: BoxDecoration(
                                color: Colors.red.shade100,
                                border: Border.all(color: Colors.red.shade300),
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text('Realizado por el supervisor'),
                          ],
                        ),
                      ),
                      Expanded(
                        child: ResponsiveDataTable(
                          headingRowColor: MaterialStateProperty.all(
                            Colors.blue.shade50,
                          ),
                          columns: const [
                            DataColumn(label: Text('ID')),
                            DataColumn(label: Text('Código')),
                            DataColumn(label: Text('Operador')),
                            DataColumn(label: Text('Supervisor')),
                            DataColumn(label: Text('Equipo')),
                            DataColumn(label: Text('Estado')),
                            DataColumn(label: Text('Fecha Registro')),
                            DataColumn(label: Text('Fecha Aprobación')),
                            DataColumn(label: Text('Fecha Confirmación')),
                            DataColumn(label: Text('Fecha Finalización')),
                            DataColumn(label: Text('Motivo Eliminación')),
                            DataColumn(label: Text('Usuario Registro')),
                          ],
                          rows: controller.formularios.map((f) {
                            return DataRow(
                              cells: [
                                DataCell(
                                    SelectableText(f.inFormulario.toString())),
                                DataCell(SelectableText(f.vcCodigoFormulario)),
                                DataCell(SelectableText(f.operador)),
                                DataCell(SelectableText(f.supervisor)),
                                DataCell(SelectableText(f.vcActivoFijo)),
                                DataCell(SelectableText(f.vcEstado)),
                                DataCell(
                                  Container(
                                    width: double.infinity,
                                    height: double.infinity,
                                    margin: const EdgeInsets.only(bottom: 1),
                                    alignment: Alignment.centerLeft,
                                    color: Colors.blue.shade100,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 6),
                                    child: SelectableText(
                                        _formatearFechaConHora(
                                            f.dtFechaRegistro)),
                                  ),
                                ),
                                DataCell(
                                  Container(
                                    width: double.infinity,
                                    height: double.infinity,
                                    margin: const EdgeInsets.only(bottom: 1),
                                    alignment: Alignment.centerLeft,
                                    color: Colors.red.shade100,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 6),
                                    child: SelectableText(
                                        _formatearFechaConHora(
                                            f.dtFechaAprobacion)),
                                  ),
                                ),
                                DataCell(
                                  Container(
                                    width: double.infinity,
                                    height: double.infinity,
                                    margin: const EdgeInsets.only(bottom: 1),
                                    alignment: Alignment.centerLeft,
                                    color: Colors.blue.shade100,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 6),
                                    child: SelectableText(
                                        _formatearFechaConHora(
                                            f.dtFechaConfirmacion)),
                                  ),
                                ),
                                DataCell(
                                  Container(
                                    width: double.infinity,
                                    height: double.infinity,
                                    margin: const EdgeInsets.only(bottom: 1),
                                    alignment: Alignment.centerLeft,
                                    color: Colors.red.shade100,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 6),
                                    child: SelectableText(
                                        _formatearFechaConHora(
                                            f.dtFechaFinalizacion)),
                                  ),
                                ),
                                DataCell(SelectableText(
                                    f.vcMotivoEliminacion ?? '-')),
                                DataCell(
                                    SelectableText(f.vcUsuarioRegistro ?? '-')),
                              ],
                            );
                          }).toList(),
                        ),
                      ),
                    ],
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
    _operadorController.dispose();
    _supervisorController.dispose();
    _estadoController.dispose();
    super.dispose();
  }
}
