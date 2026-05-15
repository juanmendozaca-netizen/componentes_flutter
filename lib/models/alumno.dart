class Alumno {
  final String nombre;
  final String apellido;
  final String email;
  final String grado;
  final String codigo;

  Alumno({
    required this.nombre,
    required this.apellido,
    required this.email,
    required this.grado,
    required this.codigo,
  });

  String get nombreCompleto => '$nombre $apellido';
}

