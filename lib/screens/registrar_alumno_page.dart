import 'package:flutter/material.dart';
import '../data.dart';
import '../models/alumno.dart';

class RegistrarAlumnoPage extends StatefulWidget {
  const RegistrarAlumnoPage({super.key});

  @override
  State<RegistrarAlumnoPage> createState() => _RegistrarAlumnoPageState();
}

class _RegistrarAlumnoPageState extends State<RegistrarAlumnoPage> {
  final _nombreCtrl = TextEditingController();
  final _apellidoCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  String _gradoSeleccionado = '1ro Primaria';

  final List<String> _grados = [
    '1ro Primaria',
    '2do Primaria',
    '3ro Primaria',
    '4to Primaria',
    '5to Primaria',
    '6to Primaria',
    '1ro Secundaria',
    '2do Secundaria',
    '3ro Secundaria',
    '4to Secundaria',
    '5to Secundaria',
  ];

  void _registrar() {
    final nombre = _nombreCtrl.text.trim();
    final apellido = _apellidoCtrl.text.trim();
    final email = _emailCtrl.text.trim();

    if (nombre.isEmpty || apellido.isEmpty || email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor completa todos los campos.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Generar código automático
    final codigo = 'A${(listaAlumnos.length + 1).toString().padLeft(3, '0')}';

    final nuevo = Alumno(
      nombre: nombre,
      apellido: apellido,
      email: email,
      grado: _gradoSeleccionado,
      codigo: codigo,
    );

    listaAlumnos.add(nuevo);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Alumno "${nuevo.nombreCompleto}" registrado con éxito 🎉',
        ),
        backgroundColor: Colors.green,
      ),
    );

    // Limpiar formulario
    _nombreCtrl.clear();
    _apellidoCtrl.clear();
    _emailCtrl.clear();
    setState(() => _gradoSeleccionado = '1ro Primaria');
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _apellidoCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        title: const Text('Registrar Alumno'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Encabezado
            Card(
              color: Colors.green.shade50,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.person_add, color: Colors.green, size: 32),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Nuevo Alumno',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          'Completa el formulario y guarda',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Formulario
            _buildCampo(
              controller: _nombreCtrl,
              label: 'Nombre',
              icono: Icons.person_outline,
            ),
            const SizedBox(height: 16),
            _buildCampo(
              controller: _apellidoCtrl,
              label: 'Apellido',
              icono: Icons.person_outline,
            ),
            const SizedBox(height: 16),
            _buildCampo(
              controller: _emailCtrl,
              label: 'Email',
              icono: Icons.email_outlined,
              tipo: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),

            // Selector de grado
            DropdownButtonFormField<String>(
              value: _gradoSeleccionado,
              decoration: InputDecoration(
                labelText: 'Grado',
                prefixIcon: const Icon(Icons.school_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              items: _grados
                  .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                  .toList(),
              onChanged: (val) => setState(() => _gradoSeleccionado = val!),
            ),
            const SizedBox(height: 30),

            // Botón guardar
            ElevatedButton.icon(
              onPressed: _registrar,
              icon: const Icon(Icons.save),
              label: const Text(
                'GUARDAR ALUMNO',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCampo({
    required TextEditingController controller,
    required String label,
    required IconData icono,
    TextInputType tipo = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: tipo,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icono),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
