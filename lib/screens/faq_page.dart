import 'package:flutter/material.dart';

class FaqPage extends StatefulWidget {
  const FaqPage({super.key});

  @override
  State<FaqPage> createState() => _FaqPageState();
}

class _FaqPageState extends State<FaqPage> {
  final List<Map<String, String>> _faqs = [
    {
      'pregunta': '¿Cómo registro un nuevo alumno?',
      'respuesta':
          'Ve al menú principal y selecciona "Registrar Alumno". Completa el formulario con el nombre, apellido, email y grado del alumno, luego presiona "Guardar Alumno".',
    },
    {
      'pregunta': '¿Puedo eliminar un alumno registrado?',
      'respuesta':
          'Sí. En la sección "Listar Alumnos", presiona el ícono de basura (🗑) al lado del alumno que deseas eliminar. Se pedirá confirmación antes de borrar.',
    },
    {
      'pregunta': '¿Los datos se guardan permanentemente?',
      'respuesta':
          'En esta versión los datos se almacenan en memoria. Cuando cierras la aplicación, los datos se pierden. Una futura versión incluirá base de datos.',
    },
    {
      'pregunta': '¿Cómo cambio mi contraseña?',
      'respuesta':
          'Por el momento la aplicación no tiene gestión de usuarios. Cualquier email y contraseña válidos permiten el acceso. Próximamente se implementará autenticación real.',
    },
    {
      'pregunta': '¿Cuántos alumnos puedo registrar?',
      'respuesta':
          'No hay un límite establecido. Puedes registrar tantos alumnos como necesites. El código se genera automáticamente (A001, A002, etc.).',
    },
    {
      'pregunta': '¿Cómo cierro sesión correctamente?',
      'respuesta':
          'En el menú principal, selecciona "Cerrar Sesión" y confirma la acción en el diálogo. Serás redirigido a la pantalla de inicio de sesión.',
    },
    {
      'pregunta': '¿La app funciona sin internet?',
      'respuesta':
          'Sí, esta versión funciona completamente sin conexión a internet, ya que los datos se manejan localmente en el dispositivo.',
    },
  ];

  int? _expandido;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        title: const Text('Preguntas Frecuentes'),
      ),
      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: Colors.purple.shade50,
            child: Row(
              children: [
                const Icon(Icons.help, color: Colors.purple, size: 32),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Centro de Ayuda',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      '${_faqs.length} preguntas disponibles',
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

          // Lista de preguntas con ExpansionTile (ListView)
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: _faqs.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final faq = _faqs[index];
                final estaExpandido = _expandido == index;

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: estaExpandido
                        ? const BorderSide(color: Colors.purple, width: 1.5)
                        : BorderSide.none,
                  ),
                  elevation: 2,
                  child: ExpansionTile(
                    tilePadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    initiallyExpanded: false,
                    onExpansionChanged: (abierto) {
                      setState(() => _expandido = abierto ? index : null);
                    },
                    leading: CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.purple.withOpacity(0.15),
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(
                          color: Colors.purple,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    title: Text(
                      faq['pregunta']!,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: estaExpandido ? Colors.purple : Colors.black87,
                      ),
                    ),
                    trailing: Icon(
                      estaExpandido
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      color: Colors.purple,
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.purple.shade50,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            faq['respuesta']!,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black87,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ],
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
