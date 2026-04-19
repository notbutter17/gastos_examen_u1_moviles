import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../models/gasto.dart';
import '../viewmodels/gasto_viewmodel.dart';
import '../utils/tema.dart';

class PantallaDetalle extends StatelessWidget {
  final Gasto gasto;

  const PantallaDetalle({super.key, required this.gasto});

  @override
  Widget build(BuildContext context) {
    final fmtMonto = NumberFormat.currency(locale: 'es_PE', symbol: 'S/ ');
    final fmtFecha = DateFormat("d 'de' MMMM 'de' yyyy, HH:mm", 'es');

    final descripcion = gasto.descripcion.isEmpty
        ? 'Sin descripción'
        : gasto.descripcion;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // monto destacado
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 24),
            decoration: BoxDecoration(
              color: TemaApp.superficie,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: TemaApp.borde),
            ),
            child: Column(
              children: [
                Icon(
                  TemaApp.iconoCategoria(gasto.categoria),
                  size: 36,
                  color: TemaApp.primario,
                ),
                const SizedBox(height: 12),
                Text(
                  fmtMonto.format(gasto.monto),
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: TemaApp.textoOscuro,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  gasto.nombre,
                  style: const TextStyle(
                    fontSize: 14,
                    color: TemaApp.textoGris,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // datos
          Container(
            decoration: BoxDecoration(
              color: TemaApp.superficie,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: TemaApp.borde),
            ),
            child: Column(
              children: [
                _Fila(etiqueta: 'Nombre', valor: gasto.nombre),
                const Divider(height: 1, color: TemaApp.borde),
                _Fila(etiqueta: 'Categoría', valor: gasto.categoria),
                const Divider(height: 1, color: TemaApp.borde),
                _Fila(
                  etiqueta: 'Fecha',
                  valor: fmtFecha.format(gasto.fechaRegistro),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // descripcion
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: TemaApp.superficie,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: TemaApp.borde),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Descripción',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: TemaApp.textoOscuro,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  descripcion,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.4,
                    color: gasto.descripcion.isEmpty
                        ? TemaApp.textoMuyGris
                        : TemaApp.textoGris,
                    fontStyle: gasto.descripcion.isEmpty
                        ? FontStyle.italic
                        : FontStyle.normal,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          OutlinedButton.icon(
            onPressed: () => _confirmarEliminar(context),
            icon: const Icon(Icons.delete_outline, size: 18),
            label: const Text('Eliminar gasto'),
            style: OutlinedButton.styleFrom(
              foregroundColor: TemaApp.rojo,
              side: const BorderSide(color: TemaApp.rojo),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmarEliminar(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Eliminar gasto'),
          content: Text('¿Seguro que quieres eliminar "${gasto.nombre}"?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                context.read<GastoViewModel>().eliminarGasto(gasto.id);
                Navigator.pop(ctx);
                Navigator.pop(context);
              },
              child: const Text(
                'Eliminar',
                style: TextStyle(color: TemaApp.rojo),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Fila extends StatelessWidget {
  final String etiqueta;
  final String valor;

  const _Fila({required this.etiqueta, required this.valor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Text(
            etiqueta,
            style: const TextStyle(
              fontSize: 13,
              color: TemaApp.textoGris,
            ),
          ),
          const Spacer(),
          Flexible(
            child: Text(
              valor,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: TemaApp.textoOscuro,
              ),
            ),
          ),
        ],
      ),
    );
  }
}