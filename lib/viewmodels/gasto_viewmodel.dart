// lib/viewmodels/gasto_viewmodel.dart

import 'package:flutter/foundation.dart';
import '../models/gasto.dart';

class GastoViewModel extends ChangeNotifier {
  final List<Gasto> _gastos = [];

  List<Gasto> get gastos => List.unmodifiable(_gastos);

  double get totalGeneral =>
      _gastos.fold(0, (sum, g) => sum + g.monto);

  bool get estaVacio => _gastos.isEmpty;

  Map<String, double> get totalPorCategoria {
    final Map<String, double> totales = {};
    for (final gasto in _gastos) {
      totales[gasto.categoria] =
          (totales[gasto.categoria] ?? 0) + gasto.monto;
    }
    return totales;
  }

  void agregarGasto(Gasto gasto) {
    _gastos.insert(0, gasto);
    notifyListeners();
  }

  void eliminarGasto(String id) {
    _gastos.removeWhere((g) => g.id == id);
    notifyListeners();
  }
}
