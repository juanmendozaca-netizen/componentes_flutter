import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Opciones del menú principal
    final List<Map<String, dynamic>> menuItems = [
      {
        'titulo': 'Mi Perfil',
        'subtitulo': 'Ver información de la cuenta',
        'icono': Icons.person,
        'color': Colors.blue,
        'ruta': '/perfil',
      },
      {
        'titulo': 'Registrar Alumno',
        'subtitulo': 'Agregar un nuevo alumno al sistema',
        'icono': Icons.person_add,
        'color': Colors.green,
        'ruta': '/registrar',
      },
      {
        'titulo': 'Listar Alumnos',
        'subtitulo': 'Ver todos los alumnos registrados',
        'icono': Icons.people,
        'color': Colors.orange,
        'ruta': '/alumnos',
      },
      {
        'titulo': 'Preguntas Frecuentes',
        'subtitulo': 'Ayuda y soporte',
        'icono': Icons.help_outline,
        'color': Colors.purple,
        'ruta': '/faq',
      },
      {
        'titulo': 'Cerrar Sesión',
        'subtitulo': 'Salir de la aplicación',
        'icono': Icons.logout,
        'color': Colors.red,
        'ruta': '/logout',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        title: const Text(
          'EscuelaApp',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Banner superior
          Container(
            color: const Color(0xFF1565C0),
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 36,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.admin_panel_settings,
                    size: 38,
                    color: Color(0xFF1565C0),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Bienvenido, Administrador',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'admin@escuela.edu',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          // Menú con ListView + ListTile
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              itemCount: menuItems.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final item = menuItems[index];
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: (item['color'] as Color).withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        item['icono'] as IconData,
                        color: item['color'] as Color,
                        size: 26,
                      ),
                    ),
                    title: Text(
                      item['titulo'] as String,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    subtitle: Text(
                      item['subtitulo'] as String,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 12,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Colors.grey.shade400,
                    ),
                    onTap: () {
                      if (item['ruta'] == '/logout') {
                        // Confirmar cierre de sesión
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('Cerrar Sesión'),
                            content: const Text(
                              '¿Estás seguro que deseas salir?',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx),
                                child: const Text('Cancelar'),
                              ),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                  foregroundColor: Colors.white,
                                ),
                                onPressed: () {
                                  Navigator.pop(ctx);
                                  Navigator.pushReplacementNamed(
                                    context,
                                    '/login',
                                  );
                                },
                                child: const Text('Salir'),
                              ),
                            ],
                          ),
                        );
                      } else {
                        Navigator.pushNamed(context, item['ruta'] as String);
                      }
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
