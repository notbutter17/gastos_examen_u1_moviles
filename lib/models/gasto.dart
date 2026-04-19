// lib/models/gasto.dart

class Gasto {
  final String id;
  final String nombre;
  final double monto;
  final String categoria;
  final String descripcion;
  final DateTime fechaRegistro;

  Gasto({
    required this.id,
    required this.nombre,
    required this.monto,
    required this.categoria,
    this.descripcion = '',
    DateTime? fechaRegistro,
  }) : fechaRegistro = fechaRegistro ?? DateTime.now();

  static const List<String> categorias = [
    'Alimentación',
    'Transporte',
    'Salud',
    'Entretenimiento',
    'Ropa',
    'Educación',
    'Hogar',
    'Otros',
  ];
}
