import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/familia_controller.dart';
import '../../controllers/usuario_controller.dart';
import '../../models/familia_model.dart';

class FamiliaFormView extends StatefulWidget {
  final FamiliaModel? familia;

  const FamiliaFormView({Key? key, this.familia}) : super(key: key);

  @override
  State<FamiliaFormView> createState() => _FamiliaFormViewState();
}

class _FamiliaFormViewState extends State<FamiliaFormView> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nombreController;
  late TextEditingController _codigoController;
  late TextEditingController _claseController;
  late TextEditingController _subclaseController;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nombreController = TextEditingController(
      text: widget.familia?.vcFamilia ?? '',
    );
    _codigoController = TextEditingController(
      text: widget.familia?.vcCodigoFamilia ?? '',
    );
    _claseController = TextEditingController(
      text: (widget.familia?.inClase ?? 0).toString(),
    );
    _subclaseController = TextEditingController(
      text: (widget.familia?.inSubclase ?? 0).toString(),
    );
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _codigoController.dispose();
    _claseController.dispose();
    _subclaseController.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final controller = context.read<FamiliaController>();
      final usuarioActual = context.read<UsuarioController>().sesion?.vcUsuario;
      final inClase = int.tryParse(_claseController.text.trim()) ?? 0;
      final inSubclase = int.tryParse(_subclaseController.text.trim()) ?? 0;

      if (widget.familia == null) {
        final nuevaFamilia = FamiliaModel(
          inClase: inClase,
          inSubclase: inSubclase,
          vcFamilia: _nombreController.text.trim(),
          vcCodigoFamilia: _codigoController.text.trim(),
          vcCrea: usuarioActual,
        );

        await controller.registrar(nuevaFamilia, vcUsuario: usuarioActual);
      } else {
        final familiaActualizada = FamiliaModel(
          inFamilia: widget.familia!.inFamilia,
          inClase: inClase,
          inSubclase: inSubclase,
          vcFamilia: _nombreController.text.trim(),
          vcCodigoFamilia: _codigoController.text.trim(),
          vcModifica: usuarioActual,
        );

        await controller.actualizar(familiaActualizada, vcUsuario: usuarioActual);
      }

      if (mounted) {
        Navigator.of(context).pop(true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.familia == null
                  ? 'Familia creada exitosamente'
                  : 'Familia actualizada exitosamente',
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
    final isEditing = widget.familia != null;

    return AlertDialog(
      title: Text(isEditing ? 'Editar Familia' : 'Nueva Familia'),
      content: Form(
        key: _formKey,
        child: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre de la Familia *',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'El nombre es obligatorio';
                  }
                  return null;
                },
                enabled: !_isLoading,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _codigoController,
                decoration: const InputDecoration(
                  labelText: 'Codigo Familia *',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'El codigo es obligatorio';
                  }
                  return null;
                },
                enabled: !_isLoading,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _claseController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Clase *',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || int.tryParse(value.trim()) == null) {
                    return 'Ingrese un numero valido';
                  }
                  return null;
                },
                enabled: !_isLoading,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _subclaseController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Subclase *',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || int.tryParse(value.trim()) == null) {
                    return 'Ingrese un numero valido';
                  }
                  return null;
                },
                enabled: !_isLoading,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: _isLoading ? null : _guardar,
          child: _isLoading
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(isEditing ? 'Actualizar' : 'Crear'),
        ),
      ],
    );
  }
}
