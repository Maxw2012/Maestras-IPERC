import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/equipo_controller.dart';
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
  late TextEditingController _familiaController;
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
    _familiaController = TextEditingController(
      text: (widget.equipo?.inFamilia ?? 0).toString(),
    );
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
  }

  @override
  void dispose() {
    _familiaController.dispose();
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
      final inFamilia = int.tryParse(_familiaController.text.trim()) ?? 0;
      final inEstado = int.tryParse(_estadoController.text.trim());
      final vcSerie = _serieController.text.trim();
      final vcObservacion = _observacionController.text.trim();

      if (widget.equipo == null) {
        final nuevoEquipo = EquipoModel(
          inFamilia: inFamilia,
          vcActivoFijo: _nombreController.text.trim(),
          vcIdentificacion: _identificacionController.text.trim(),
          vcCodigoActivoFijo: _codigoController.text.trim(),
          vcSerie: vcSerie.isEmpty ? null : vcSerie,
          vcObservacion: vcObservacion.isEmpty ? null : vcObservacion,
          inEstado: inEstado,
          vcCrea: usuarioActual,
        );

        await controller.registrar(nuevoEquipo, vcUsuario: usuarioActual);
      } else {
        final equipoActualizado = EquipoModel(
          inActivoFijo: widget.equipo!.inActivoFijo,
          inFamilia: inFamilia,
          vcActivoFijo: _nombreController.text.trim(),
          vcIdentificacion: _identificacionController.text.trim(),
          vcCodigoActivoFijo: _codigoController.text.trim(),
          vcSerie: vcSerie.isEmpty ? null : vcSerie,
          vcObservacion: vcObservacion.isEmpty ? null : vcObservacion,
          inEstado: inEstado,
          vcModifica: usuarioActual,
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
                TextFormField(
                  controller: _familiaController,
                  decoration: const InputDecoration(labelText: 'ID Familia *'),
                  keyboardType: TextInputType.number,
                  validator: (value) =>
                      (value == null || value.trim().isEmpty)
                          ? 'Campo requerido'
                          : null,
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
