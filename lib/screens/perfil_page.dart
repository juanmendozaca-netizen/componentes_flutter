import 'package:flutter/material.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        title: const Text('Mi Perfil'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Foto de perfil
            const SizedBox(height: 20),
            const CircleAvatar(
              radius: 55,
              backgroundColor: Color(0xFF1565C0),
              child: Icon(Icons.person, size: 65, color: Colors.white),
            ),
            const SizedBox(height: 16),
            const Text(
              'Administrador General',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Text(
              'admin@escuela.edu',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // Card con la info del perfil
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: Column(
                children: [
                  _infoTile(Icons.badge, 'Nombre completo', 'Juan Mendoza Calderon'),
                  const Divider(height: 1),
                  _infoTile(Icons.email, 'Email', 'juan.admin@escuela.edu'),
                  const Divider(height: 1),
                  _infoTile(Icons.phone, 'Teléfono', '+51 987 654 321'),
                  const Divider(height: 1),
                  _infoTile(Icons.work, 'Cargo', 'Administrador'),
                  const Divider(height: 1),
                  _infoTile(
                    Icons.calendar_today,
                    'Miembro desde',
                    'Enero 2024',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Card estadísticas
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Estadísticas',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _statBox('Alumnos', '3', Colors.blue),
                        _statBox('Cursos', '5', Colors.green),
                        _statBox('Reportes', '12', Colors.orange),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoTile(IconData icono, String label, String valor) {
    return ListTile(
      leading: Icon(icono, color: const Color(0xFF1565C0)),
      title: Text(
        label,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
      subtitle: Text(
        valor,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _statBox(String label, String valor, Color color) {
    return Column(
      children: [
        Text(
          valor,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
      ],
    );
  }
}
