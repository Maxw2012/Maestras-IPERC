import 'package:flutter/material.dart';
import 'package:flutter_prueba/controllers/usuario_controller.dart';
import 'package:provider/provider.dart';

class ControlIngresoView extends StatefulWidget {
  const ControlIngresoView({super.key});

  @override
  State<ControlIngresoView> createState() => _ControlIngresoViewState();
}

class _ControlIngresoViewState extends State<ControlIngresoView> {
  final List<Map<String, dynamic>> _tablas = [
    {
      'titulo': 'Servicio',
      'icono': Icons.category,
      'color': const Color(0xFF0072C6),
      'ruta': '/servicio',
    },
    {
      'titulo': 'Ubicación',
      'icono': Icons.location_on,
      'color': const Color(0xFF00A300),
      'ruta': '/ubicacion',
    },
    {
      'titulo': 'Dispositivo',
      'icono': Icons.router,
      'color': const Color(0xFFFF8C00),
      'ruta': '/dispositivo',
    },
    {
      'titulo': 'Dispositivo-Ubicación',
      'icono': Icons.device_hub,
      'color': const Color(0xFF7E3878),
      'ruta': '/dispositivo-ubicacion',
    },
    {
      'titulo': 'Acceso',
      'icono': Icons.badge,
      'color': const Color(0xFF00ABA9),
      'ruta': '/acceso',
    },
    {
      'titulo': 'Maestros',
      'icono': Icons.list_alt,
      'color': const Color(0xFFE3008C),
      'ruta': '/maestro',
    },
    {
      'titulo': 'Maestros Detalle',
      'icono': Icons.view_list,
      'color': const Color(0xFFF09609),
      'ruta': '/maestro-detalle',
    },
    {
      'titulo': 'Personal Externo',
      'icono': Icons.people_outline,
      'color': const Color(0xFF00A0B0),
      'ruta': '/personal-externo',
    },
    {
      'titulo': 'Reporte',
      'icono': Icons.assessment,
      'color': const Color(0xFF9C27B0),
      'ruta': '/marcacion-reporte',
    },
  ];

  void _navigateToTable(String ruta) {
    Navigator.pushNamed(context, ruta);
  }

  @override
  Widget build(BuildContext context) {
    final usuarioController = context.watch<UsuarioController>();
    final sesion = usuarioController.sesion;
    final nombreUsuario = sesion != null
        ? '${sesion.vcPrimerNombre} ${sesion.vcApellidoPaterno}'.trim()
        : 'Usuario';

    return Scaffold(
      backgroundColor: const Color(0xFFEFEFEF),
      body: Column(
        children: [
          // Header estilo Metro
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
            color: Colors.white,
            child: Row(
              children: [
                Image.asset(
                  'assets/logo.png',
                  height: 40,
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.business,
                    size: 40,
                    color: Color(0xFF0072C6),
                  ),
                ),
                const SizedBox(width: 16),
                const Text(
                  'Mantenimiento de Control de Ingreso',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w300,
                    color: Color(0xFF333333),
                  ),
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0072C6),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.person, color: Colors.white, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        nombreUsuario,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Body con Metro Tiles
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Operativos',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w300,
                      color: Color(0xFF666666),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: _tablas.map((tabla) {
                      return _buildMetroTile(
                        titulo: tabla['titulo'],
                        icono: tabla['icono'],
                        color: tabla['color'],
                        onTap: () => _navigateToTable(tabla['ruta']),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetroTile({
    required String titulo,
    required IconData icono,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          color: color,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icono,
              color: Colors.white,
              size: 72,
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                titulo,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
