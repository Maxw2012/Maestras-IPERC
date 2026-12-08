import 'package:flutter/material.dart';
import 'package:flutter_prueba/controllers/dispositivo_equipo_controller.dart';
import 'package:flutter_prueba/controllers/dispositivo_controller.dart';
import 'package:flutter_prueba/controllers/equipo_controller.dart';
import 'package:flutter_prueba/controllers/usuario_controller.dart';
import 'package:flutter_prueba/models/dispositivo_equipo_model.dart';
import 'package:provider/provider.dart';

class DispositivoEquipoFormView extends StatefulWidget {
  final DispositivoEquipoModel? item;

  const DispositivoEquipoFormView({super.key, this.item});

  @override
  State<DispositivoEquipoFormView> createState() =>
      _DispositivoEquipoFormViewState();
}

class _DispositivoEquipoFormViewState
    extends State<DispositivoEquipoFormView> {
  final _formKey = GlobalKey<FormState>();

  int? _selectedDispositivo;
  int? _selectedEquipo;
  DateTime? _fechaInicio;
  DateTime? _fechaFinal;
  int _estado = 1;
  bool _isLoading = false;
  String? _errorMessage;

  DateTime? _parseDateFromApi(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return null;

    try {
      // Intentar formato del API: "2/21/2025 12:00:00 AM"
      final parts = dateStr.split(' ');
      if (parts.length >= 1) {
        final dateParts = parts[0].split('/');
        if (dateParts.length == 3) {
          final month = int.parse(dateParts[0]);
          final day = int.parse(dateParts[1]);
          final year = int.parse(dateParts[2]);
          return DateTime(year, month, day);
        }
      }
    } catch (e) {
      print('Error parseando fecha: $e');
    }

    // Intentar con DateTime.tryParse como fallback (ISO 8601)
    return DateTime.tryParse(dateStr);
  }

  @override
  void initState() {
    super.initState();
    if (widget.item != null) {
      _selectedDispositivo = widget.item!.inDispositivo;
      _selectedEquipo = widget.item!.inEquipo;
      _fechaInicio = _parseDateFromApi(widget.item!.dtFechaInicio);
      _fechaFinal = _parseDateFromApi(widget.item!.dtFechaFinal);
      _estado = widget.item!.inEstado;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<DispositivoController>().listar();
      context.read<EquipoController>().listar();
    });
  }

  Future<void> _selectDate(BuildContext context, bool isInicio) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isInicio
          ? (_fechaInicio ?? DateTime.now())
          : (_fechaFinal ?? DateTime.now().add(const Duration(days: 365))),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        if (isInicio) {
          _fechaInicio = picked;
        } else {
          _fechaFinal = picked;
        }
      });
    }
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedDispositivo == null) {
      setState(() => _errorMessage = 'Debe seleccionar un dispositivo');
      return;
    }

    if (_selectedEquipo == null) {
      setState(() => _errorMessage = 'Debe seleccionar un equipo');
      return;
    }

    if (_fechaInicio == null) {
      setState(() => _errorMessage = 'Debe seleccionar una fecha de inicio');
      return;
    }

    if (_fechaFinal != null && _fechaFinal!.isBefore(_fechaInicio!)) {
      setState(() => _errorMessage =
          'La fecha final no puede ser menor que la fecha de inicio');
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final controller = context.read<DispositivoEquipoController>();
      final usuarioController = context.read<UsuarioController>();
      final usuario = usuarioController.sesion!.vcUsuario;

      final model = DispositivoEquipoModel(
        inDispositivoEquipo: widget.item?.inDispositivoEquipo,
        inDispositivo: _selectedDispositivo!,
        inEquipo: _selectedEquipo!,
        inEstado: _estado,
        dtFechaInicio: _fechaInicio!.toIso8601String(),
        dtFechaFinal: _fechaFinal?.toIso8601String(),
        vcUsuarioRegistro:
            widget.item == null ? usuario : widget.item!.vcUsuarioRegistro,
        vcUsuarioModificacion: widget.item != null ? usuario : null,
      );

      bool exito;
      if (widget.item == null) {
        exito = await controller.registrar(model, usuario);
      } else {
        exito = await controller.actualizar(model, usuario);
      }

      if (!mounted) return;

      if (exito) {
        Navigator.of(context).pop(true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.item == null
                ? 'Asignación registrada correctamente'
                : 'Asignación actualizada correctamente'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage =
              controller.error ?? 'No se pudo guardar la asignación';
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorMessage = e.toString();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final dispositivoController = context.watch<DispositivoController>();
    final equipoController = context.watch<EquipoController>();

    return Dialog(
      child: Container(
        width: 600,
        constraints: const BoxConstraints(maxHeight: 700),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              color: Colors.purple.shade700,
              child: Row(
                children: [
                  const Icon(Icons.link, color: Colors.white),
                  const SizedBox(width: 12),
                  Text(
                    widget.item == null
                        ? 'Nueva Asignación Dispositivo-Equipo'
                        : 'Editar Asignación Dispositivo-Equipo',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(false),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_errorMessage != null)
                        Container(
                          padding: const EdgeInsets.all(12),
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            border: Border.all(color: Colors.red.shade300),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.error_outline,
                                  color: Colors.red.shade700),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  _errorMessage!,
                                  style: TextStyle(color: Colors.red.shade700),
                                ),
                              ),
                            ],
                          ),
                        ),
                      const Text('Dispositivo *',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<int>(
                        value: _selectedDispositivo,
                        isExpanded: true,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8)),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                        ),
                        items: dispositivoController.dispositivos
                            .map((dispositivo) {
                          return DropdownMenuItem<int>(
                            value: dispositivo.inDispositivo,
                            child: Text(
                              '${dispositivo.vcDispositivo} - ${dispositivo.vcMAC}',
                              overflow: TextOverflow.ellipsis,
                            ),
                          );
                        }).toList(),
                        onChanged: (value) =>
                            setState(() => _selectedDispositivo = value),
                        validator: (value) =>
                            value == null ? 'Campo requerido' : null,
                      ),
                      const SizedBox(height: 16),
                      const Text('Equipo *',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<int>(
                        value: _selectedEquipo,
                        isExpanded: true,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8)),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                        ),
                        items: equipoController.equipos
                            .map((equipo) {
                          return DropdownMenuItem<int>(
                            value: equipo.inActivoFijo,
                            child: Text(
                              '${equipo.vcActivoFijo}${equipo.vcIdentificacion != null && equipo.vcIdentificacion!.isNotEmpty ? " - ${equipo.vcIdentificacion}" : ""}',
                              overflow: TextOverflow.ellipsis,
                            ),
                          );
                        }).toList(),
                        onChanged: (value) =>
                            setState(() => _selectedEquipo = value),
                        validator: (value) =>
                            value == null ? 'Campo requerido' : null,
                      ),
                      const SizedBox(height: 16),
                      const Text('Fecha Inicio *',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: () => _selectDate(context, true),
                        child: InputDecorator(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8)),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                            suffixIcon: const Icon(Icons.calendar_today),
                          ),
                          child: Text(
                            _fechaInicio != null
                                ? '${_fechaInicio!.day}/${_fechaInicio!.month}/${_fechaInicio!.year}'
                                : 'Seleccionar fecha',
                            style: TextStyle(
                              color: _fechaInicio != null
                                  ? Colors.black
                                  : Colors.grey,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text('Fecha Final',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: () => _selectDate(context, false),
                        child: InputDecorator(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8)),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                            suffixIcon: const Icon(Icons.calendar_today),
                          ),
                          child: Text(
                            _fechaFinal != null
                                ? '${_fechaFinal!.day}/${_fechaFinal!.month}/${_fechaFinal!.year}'
                                : 'Seleccionar fecha (opcional)',
                            style: TextStyle(
                              color: _fechaFinal != null
                                  ? Colors.black
                                  : Colors.grey,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Estado',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _estado == 1 ? 'Activo' : 'Inactivo',
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                            Switch(
                              value: _estado == 1,
                              onChanged: (value) {
                                setState(() {
                                  _estado = value ? 1 : 0;
                                });
                              },
                              activeColor: Colors.teal.shade700,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                border: Border(top: BorderSide(color: Colors.grey.shade300)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: _isLoading
                        ? null
                        : () => Navigator.of(context).pop(false),
                    child: const Text('Cancelar'),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    onPressed: _isLoading ? null : _guardar,
                    icon: _isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white),
                          )
                        : const Icon(Icons.save),
                    label: Text(_isLoading ? 'Guardando...' : 'Guardar'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple.shade700,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 12),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}