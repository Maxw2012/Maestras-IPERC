import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/dispositivo_controller.dart';
import '../../controllers/usuario_controller.dart';
import '../../models/dispositivo_model.dart';

class DispositivoFormView extends StatefulWidget {
  final DispositivoModel? dispositivo; // null = crear, con datos = editar

  const DispositivoFormView({Key? key, this.dispositivo}) : super(key: key);

  @override
  State<DispositivoFormView> createState() => _DispositivoFormViewState();
}

class _DispositivoFormViewState extends State<DispositivoFormView> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _dispositivoController;
  late TextEditingController _macController;
  late TextEditingController _marcaController;
  late bool _estado;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _dispositivoController = TextEditingController(
      text: widget.dispositivo?.vcDispositivo ?? '',
    );
    _macController = TextEditingController(
      text: widget.dispositivo?.vcMAC ?? '',
    );
    _marcaController = TextEditingController(
      text: widget.dispositivo?.vcMarca ?? '',
    );
    _estado = widget.dispositivo != null ? widget.dispositivo!.inEstado == 1 : true;
  }

  @override
  void dispose() {
    _dispositivoController.dispose();
    _macController.dispose();
    _marcaController.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final controller = context.read<DispositivoController>();
      final usuarioActual = context.read<UsuarioController>().sesion!.vcUsuario;

      bool exito;

      if (widget.dispositivo == null) {
        // Crear nuevo
        final nuevoDispositivo = DispositivoModel(
          vcDispositivo: _dispositivoController.text.trim(),
          vcMAC: _macController.text.trim(),
          vcMarca: _marcaController.text.trim(),
          inEstado: _estado ? 1 : 0,
        );
        final nuevoId = await controller.registrar(nuevoDispositivo, usuarioActual);
        exito = nuevoId != null;
      } else {
        // Actualizar existente
        final dispositivoActualizado = DispositivoModel(
          inDispositivo: widget.dispositivo!.inDispositivo,
          vcDispositivo: _dispositivoController.text.trim(),
          vcMAC: _macController.text.trim(),
          vcMarca: _marcaController.text.trim(),
          inEstado: _estado ? 1 : 0,
        );
        exito = await controller.actualizar(dispositivoActualizado, usuarioActual);
      }

      if (!mounted) return;

      if (exito) {
        Navigator.of(context).pop(true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.dispositivo == null
                  ? 'Dispositivo creado exitosamente'
                  : 'Dispositivo actualizado exitosamente',
            ),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(controller.error ?? 'No se pudo guardar el dispositivo'),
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
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.dispositivo != null;

    return AlertDialog(
      title: Text(isEditing ? 'Editar Dispositivo' : 'Nuevo Dispositivo'),
      content: Form(
        key: _formKey,
        child: SizedBox(
          width: 400,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _dispositivoController,
                  decoration: const InputDecoration(
                    labelText: 'Nombre del Dispositivo *',
                    border: OutlineInputBorder(),
                    hintText: 'Ej: Lector Biométrico Almacén',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'El nombre del dispositivo es obligatorio';
                    }
                    return null;
                  },
                  enabled: !_isLoading,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _macController,
                  decoration: const InputDecoration(
                    labelText: 'Dirección MAC *',
                    border: OutlineInputBorder(),
                    hintText: 'Ej: 00:1A:2B:3C:4D:5E',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'La dirección MAC es obligatoria';
                    }
                    return null;
                  },
                  enabled: !_isLoading,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _marcaController,
                  decoration: const InputDecoration(
                    labelText: 'Marca *',
                    border: OutlineInputBorder(),
                    hintText: 'Ej: Cisco, TP-Link',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'La marca es obligatoria';
                    }
                    return null;
                  },
                  enabled: !_isLoading,
                ),
                const SizedBox(height: 16),
                SwitchListTile(
                  title: const Text('Estado'),
                  subtitle: Text(_estado ? 'Activo' : 'Inactivo'),
                  value: _estado,
                  onChanged: _isLoading
                      ? null
                      : (value) {
                          setState(() => _estado = value);
                        },
                ),
              ],
            ),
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