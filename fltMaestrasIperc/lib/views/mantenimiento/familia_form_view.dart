import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/auxiliares_controller.dart';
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
  int? _selectedClase;
  int? _selectedSubclase;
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
    _selectedClase = widget.familia?.inClase;
    _selectedSubclase = widget.familia?.inSubclase;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AuxiliaresController>().cargarClasesYSubclases();
    });
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _codigoController.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final controller = context.read<FamiliaController>();
      final usuarioActual = context.read<UsuarioController>().sesion?.vcUsuario;
      final inClase = _selectedClase ?? 0;
      final inSubclase = _selectedSubclase ?? 0;

      if (widget.familia == null) {
        final nuevaFamilia = FamiliaModel(
          inClase: inClase,
          inSubclase: inSubclase,
          vcFamilia: _nombreController.text.trim(),
          vcCodigoFamilia: null, //_codigoController.text.trim(),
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
    final auxController = context.watch<AuxiliaresController>();
    final clases = auxController.clases;
    final subclases = auxController.subclases;

    final claseValue =
        clases.any((c) => c.inClase == _selectedClase) ? _selectedClase : null;
    final subclaseValue =
        subclases.any((s) => s.inSubclase == _selectedSubclase)
            ? _selectedSubclase
            : null;

    return AlertDialog(
      title: Text(isEditing ? 'Editar Familia' : 'Nueva Familia'),
      content: SizedBox(
        width: 450,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<int>(
                  value: claseValue,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Clase *'),
                  items: clases
                      .map((c) => DropdownMenuItem<int>(
                            value: c.inClase,
                            child: Text('${c.vcClase.trim()} (${c.inClase})'),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedClase = value;
                    });
                  },
                  validator: (value) =>
                      value == null ? 'Campo requerido' : null,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int>(
                  value: subclaseValue,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Subclase *'),
                  items: subclases
                      .map((s) => DropdownMenuItem<int>(
                            value: s.inSubclase,
                            child: Text('${s.vcSubclase.trim()} (${s.inSubclase})'),
                          ))
                      .toList(),
                  onChanged: (value) =>
                      setState(() => _selectedSubclase = value),
                  validator: (value) =>
                      value == null ? 'Campo requerido' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _nombreController,
                  decoration: const InputDecoration(labelText: 'Familia *'),
                  validator: (value) =>
                      (value == null || value.trim().isEmpty)
                          ? 'Campo requerido'
                          : null,
                ),
                // const SizedBox(height: 12),
                // TextFormField(
                //   controller: _codigoController,
                //   decoration:
                //       const InputDecoration(labelText: 'Código Familia *'),
                //   validator: (value) =>
                //       (value == null || value.trim().isEmpty)
                //           ? 'Campo requerido'
                //           : null,
                // ),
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
