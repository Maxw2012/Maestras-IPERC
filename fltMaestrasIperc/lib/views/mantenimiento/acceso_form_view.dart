import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_prueba/controllers/acceso_controller.dart';
import 'package:flutter_prueba/controllers/personal_controller.dart';
import 'package:flutter_prueba/controllers/usuario_controller.dart';
import 'package:flutter_prueba/models/acceso_model.dart';
import 'package:flutter_prueba/models/entidad_personal_model.dart';
import 'package:provider/provider.dart';

class AccesoFormView extends StatefulWidget {
  final AccesoModel? item;

  const AccesoFormView({super.key, this.item});

  @override
  State<AccesoFormView> createState() => _AccesoFormViewState();
}

class _AccesoFormViewState extends State<AccesoFormView> {
  final _formKey = GlobalKey<FormState>();
  final _busquedaController = TextEditingController();

  EntidadPersonal? _personalSeleccionado;
  int? _tipoAcceso;
  int _estado = 1;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();

    if (widget.item != null) {
      // En modo edición, crear un EntidadPersonal temporal con los datos del item
      _personalSeleccionado = EntidadPersonal(
        kInPersonal: widget.item!.inPersonal.toString(),
        inMaePersona: widget.item!.inPersonal,
        vcNombreCompleto: widget.item!.nombreCompletoDisplay,
        vcApellidoPaterno: '',
        vcApellidoMaterno: '',
        vcPrimerNombre: '',
        vcSegundoNombre: '',
        dtFechaIngreso: '',
        vcCodigo: '',
        inTipoDocumento: '',
        vcNumeroDocumento: '',
        inTipoPuesto: '',
        vcTipoPuesto: '',
        vcUsuario: '',
        vcComunicacion: '',
        kInSeccion: '',
        vcNombreSeccion: '',
        vcPosicion: '',
        inJefeInmediato: '',
        vcJefeInmediato: '',
        kInVicePresidencia: '',
        vcNombreVicePresidencia: '',
        kInDepartamento: '',
        vcNombreDepartamento: '',
        imagen: '',
        mime: '',
        extension: '',
      );
      _busquedaController.text = widget.item!.nombreCompletoDisplay;
      _tipoAcceso = widget.item!.inTipoAcceso;
      _estado = widget.item!.inEstado;
    }
  }

  @override
  void dispose() {
    _busquedaController.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final controller = context.read<AccesoController>();
      final usuarioController = context.read<UsuarioController>();
      final usuario = usuarioController.sesion!.vcUsuario;

      if (_personalSeleccionado == null) {
        setState(() {
          _isLoading = false;
          _errorMessage = 'Debe seleccionar un personal';
        });
        return;
      }

      if (_tipoAcceso == null) {
        setState(() {
          _isLoading = false;
          _errorMessage = 'Debe seleccionar un tipo de acceso';
        });
        return;
      }

      final model = AccesoModel(
        inAcceso: widget.item?.inAcceso,
        inPersonal: _personalSeleccionado!.inMaePersona,
        inTipoAcceso: _tipoAcceso!,
        inEstado: _estado,
        vcUsuarioRegistro:
            widget.item == null ? usuario : widget.item!.vcUsuarioRegistro,
        vcUsuarioModificacion: widget.item != null ? usuario : null,
      );

      if (widget.item == null) {
        await controller.registrar(model);
      } else {
        await controller.actualizar(model);
      }

      if (mounted) {
        Navigator.of(context).pop(true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.item == null
                ? 'Acceso registrado correctamente'
                : 'Acceso actualizado correctamente'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        width: 500,
        constraints: const BoxConstraints(maxHeight: 600),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              color: Colors.teal.shade700,
              child: Row(
                children: [
                  const Icon(Icons.badge, color: Colors.white),
                  const SizedBox(width: 12),
                  Text(
                    widget.item == null ? 'Nuevo Acceso' : 'Editar Acceso',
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
                      const Text('Personal *',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Consumer<PersonalController>(
                        builder: (context, personalController, child) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextFormField(
                                controller: _busquedaController,
                                decoration: InputDecoration(
                                  hintText: 'Buscar personal por nombre',
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8)),
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 12),
                                  suffixIcon: personalController.isLoading
                                      ? const Padding(
                                          padding: EdgeInsets.all(12.0),
                                          child: SizedBox(
                                            width: 20,
                                            height: 20,
                                            child: CircularProgressIndicator(
                                                strokeWidth: 2),
                                          ),
                                        )
                                      : const Icon(Icons.search),
                                ),
                                onChanged: (value) {
                                  if (value.isEmpty) {
                                    setState(
                                        () => _personalSeleccionado = null);
                                    personalController.limpiar();
                                  } else if (value.length >= 3) {
                                    personalController.buscar(value);
                                  }
                                },
                                validator: (value) {
                                  if (_personalSeleccionado == null) {
                                    return 'Debe seleccionar un personal de la lista';
                                  }
                                  return null;
                                },
                              ),
                              if (_personalSeleccionado != null)
                                Container(
                                  margin: const EdgeInsets.only(top: 8),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.teal.shade50,
                                    border:
                                        Border.all(color: Colors.teal.shade200),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(Icons.check_circle,
                                          color: Colors.teal.shade700,
                                          size: 20),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              _personalSeleccionado!
                                                  .vcNombreCompleto,
                                              style: const TextStyle(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            Text(
                                              'Código: ${_personalSeleccionado!.kInPersonal}',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.grey.shade700),
                                            ),
                                          ],
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.close, size: 20),
                                        onPressed: () {
                                          setState(() {
                                            _personalSeleccionado = null;
                                            _busquedaController.clear();
                                          });
                                          personalController.limpiar();
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              if (personalController.error != null &&
                                  _personalSeleccionado == null)
                                Container(
                                  margin: const EdgeInsets.only(top: 8),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.red.shade50,
                                    border:
                                        Border.all(color: Colors.red.shade300),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(Icons.error_outline,
                                          color: Colors.red.shade700),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          'Error: ${personalController.error}',
                                          style: TextStyle(
                                              color: Colors.red.shade700,
                                              fontSize: 12),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              if (!personalController.isLoading &&
                                  personalController.error == null &&
                                  personalController.resultados.isEmpty &&
                                  _busquedaController.text.length >= 3 &&
                                  _personalSeleccionado == null)
                                Container(
                                  margin: const EdgeInsets.only(top: 8),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.orange.shade50,
                                    border: Border.all(
                                        color: Colors.orange.shade300),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(Icons.info_outline,
                                          color: Colors.orange.shade700),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          'No se encontraron resultados para "${_busquedaController.text}"',
                                          style: TextStyle(
                                              color: Colors.orange.shade700,
                                              fontSize: 12),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              if (personalController.resultados.isNotEmpty &&
                                  _personalSeleccionado == null)
                                Container(
                                  margin: const EdgeInsets.only(top: 8),
                                  constraints:
                                      const BoxConstraints(maxHeight: 250),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(
                                        color: Colors.grey.shade400,
                                        width: 1.5),
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Material(
                                    color: Colors.transparent,
                                    child: ListView.separated(
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      itemCount:
                                          personalController.resultados.length,
                                      separatorBuilder: (context, index) =>
                                          Divider(
                                              height: 1,
                                              color: Colors.grey.shade200),
                                      itemBuilder: (context, index) {
                                        final personal = personalController
                                            .resultados[index];
                                        return InkWell(
                                          onTap: () {
                                            setState(() {
                                              _personalSeleccionado = personal;
                                              _busquedaController.text =
                                                  personal.vcNombreCompleto;
                                            });
                                            personalController.limpiar();
                                          },
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 16, vertical: 12),
                                            child: Text(
                                              personal.vcNombreCompleto,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w500,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      const Text('Tipo de Acceso *',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<int>(
                        value: _tipoAcceso,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8)),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                        ),
                        items: const [
                          DropdownMenuItem<int>(
                            value: 8,
                            child: Text('Administrador'),
                          ),
                        ],
                        onChanged: (value) =>
                            setState(() => _tipoAcceso = value),
                        validator: (value) =>
                            value == null ? 'Campo requerido' : null,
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
                      backgroundColor: Colors.teal.shade700,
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
