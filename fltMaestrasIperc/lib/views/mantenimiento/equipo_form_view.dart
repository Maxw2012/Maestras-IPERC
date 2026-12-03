import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/auxiliares_controller.dart';
import '../../controllers/equipo_controller.dart';
import '../../controllers/familia_controller.dart';
import '../../controllers/usuario_controller.dart';
import '../../models/equipo_model.dart';

class EquipoFormView extends StatefulWidget {
  final EquipoModel? equipo;

  const EquipoFormView({super.key, this.equipo});

  @override
  State<EquipoFormView> createState() => _EquipoFormViewState();
}

class _EquipoFormViewState extends State<EquipoFormView> {
  final _formKey = GlobalKey<FormState>();
  int? _selectedFamilia;
  int? _selectedMarca;
  int? _selectedModelo;
  late TextEditingController _nombreController;
  late TextEditingController _identificacionController;
  late TextEditingController _codigoController;
  late TextEditingController _serieController;
  late TextEditingController _observacionController;
  late TextEditingController _estadoController;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _selectedFamilia = widget.equipo?.inFamilia;
    _selectedMarca = widget.equipo?.inMarca;
    _selectedModelo = widget.equipo?.inModelo;
    _nombreController = TextEditingController(
      text: widget.equipo?.vcActivoFijo ?? '',
    );
    _identificacionController = TextEditingController(
      text: widget.equipo?.vcIdentificacion ?? '',
    );
    _codigoController = TextEditingController(
      text: widget.equipo?.vcCodigoActivoFijo ?? '',
    );
    _serieController = TextEditingController(
      text: widget.equipo?.vcSerie ?? '',
    );
    _observacionController = TextEditingController(
      text: widget.equipo?.vcObservacion ?? '',
    );
    _estadoController = TextEditingController(
      text: (widget.equipo?.inEstado ?? 1).toString(),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final familiaCtrl = context.read<FamiliaController>();
      if (familiaCtrl.familias.isEmpty) {
        familiaCtrl.listar();
      }
      context.read<AuxiliaresController>().cargarMarcasYModelos();
    });
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _identificacionController.dispose();
    _codigoController.dispose();
    _serieController.dispose();
    _observacionController.dispose();
    _estadoController.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final controller = context.read<EquipoController>();
      final usuarioActual = context.read<UsuarioController>().sesion?.vcUsuario;
      final inFamilia = _selectedFamilia ?? 0;
      final inEstado = int.tryParse(_estadoController.text.trim());
      final vcSerie = _serieController.text.trim();
      final vcObservacion = _observacionController.text.trim();

      if (widget.equipo == null) {
        final nuevoEquipo = EquipoModel(
          inFamilia: inFamilia,
          vcActivoFijo: _nombreController.text.trim(),
          vcIdentificacion: _identificacionController.text.trim(),
          vcCodigoActivoFijo: _codigoController.text.trim(),
          inMarca: _selectedMarca,
          inModelo: _selectedModelo,
          vcSerie: vcSerie.isEmpty ? null : vcSerie,
          vcObservacion: vcObservacion.isEmpty ? null : vcObservacion,
          inEstado: inEstado,
          vcCrea: usuarioActual,
        );

        await controller.registrar(nuevoEquipo, vcUsuario: usuarioActual);
      } else {
        final original = widget.equipo!;
        final equipoActualizado = EquipoModel(
          inActivoFijo: original.inActivoFijo,
          inFamilia: inFamilia,
          vcActivoFijo: _nombreController.text.trim(),
          vcIdentificacion: _identificacionController.text.trim(),
          vcCodigoActivoFijo: _codigoController.text.trim(),
          inMarca: _selectedMarca,
          inModelo: _selectedModelo,
          vcSerie: vcSerie.isEmpty ? null : vcSerie,
          vcObservacion: vcObservacion.isEmpty ? null : vcObservacion,
          inProveedor: original.inProveedor,
          inResponsable: original.inResponsable,
          vcModifica: usuarioActual,
          inActivoPadre: original.inActivoPadre,
          inOperativo: original.inOperativo,
          inPropietario: original.inPropietario,
          inContrato: original.inContrato,
          inAnnoFabricacion: original.inAnnoFabricacion,
          inEstado: inEstado,
          dtInicioOperacion: original.dtInicioOperacion,
          dtBaja: original.dtBaja,
          inBaja: original.inBaja,
          inPlanAnual: original.inPlanAnual,
          inSAPPM: original.inSAPPM,
        );

        await controller.actualizar(equipoActualizado, vcUsuario: usuarioActual);
      }

      if (mounted) {
        Navigator.of(context).pop(true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.equipo == null
                  ? 'Equipo creado exitosamente'
                  : 'Equipo actualizado exitosamente',
            ),
            backgroundColor: Colors.green,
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
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.equipo != null;
    final familias = context.watch<FamiliaController>().familias;
    final auxController = context.watch<AuxiliaresController>();
    final marcas = auxController.marcas;
    final modelos = auxController.modelos;

    final familiaValue =
        familias.any((f) => f.inFamilia == _selectedFamilia)
            ? _selectedFamilia
            : null;
    final marcaValue =
        marcas.any((m) => m.inMarca == _selectedMarca) ? _selectedMarca : null;
    final modeloValue = modelos.any((m) => m.inModelo == _selectedModelo)
        ? _selectedModelo
        : null;

    return AlertDialog(
      title: Text(isEditing ? 'Editar Equipo' : 'Nuevo Equipo'),
      content: SizedBox(
        width: 450,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<int>(
                  value: familiaValue,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Familia *'),
                  items: familias
                      .where((f) => f.inFamilia != null)
                      .map((f) => DropdownMenuItem<int>(
                            value: f.inFamilia!,
                            child: Text(f.vcFamilia),
                          ))
                      .toList(),
                  onChanged: (value) =>
                      setState(() => _selectedFamilia = value),
                  validator: (value) =>
                      value == null ? 'Campo requerido' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _nombreController,
                  decoration: const InputDecoration(labelText: 'Activo Fijo *'),
                  validator: (value) =>
                      (value == null || value.trim().isEmpty)
                          ? 'Campo requerido'
                          : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _identificacionController,
                  decoration:
                      const InputDecoration(labelText: 'Identificación *'),
                  validator: (value) =>
                      (value == null || value.trim().isEmpty)
                          ? 'Campo requerido'
                          : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _codigoController,
                  decoration: const InputDecoration(
                      labelText: 'Código Activo Fijo *'),
                  validator: (value) =>
                      (value == null || value.trim().isEmpty)
                          ? 'Campo requerido'
                          : null,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int>(
                  value: marcaValue,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Marca'),
                  items: marcas
                      .map((m) => DropdownMenuItem<int>(
                            value: m.inMarca,
                            child: Text(m.vcMarca),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedMarca = value;
                    });
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int>(
                  value: modeloValue,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Modelo'),
                  items: modelos
                      .map((m) => DropdownMenuItem<int>(
                            value: m.inModelo,
                            child: Text(m.vcModelo),
                          ))
                      .toList(),
                  onChanged: (value) =>
                      setState(() => _selectedModelo = value),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _serieController,
                  decoration: const InputDecoration(labelText: 'Serie'),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _observacionController,
                  decoration: const InputDecoration(labelText: 'Observación'),
                  maxLines: 2,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _estadoController,
                  decoration: const InputDecoration(labelText: 'Estado'),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isLoading ? null : () => Navigator.of(context).pop(false),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: _isLoading ? null : _guardar,
          child: _isLoading
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Guardar'),
        ),
      ],
    );
  }
}
