import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../models/gasto.dart';
import '../viewmodels/gasto_viewmodel.dart';
import '../utils/tema.dart';
import 'pantalla_agregar.dart';
import 'pantalla_detalle.dart';

class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Gastos'),
      ),
      body: Consumer<GastoViewModel>(
        builder: (context, vm, _) {
          if (vm.estaVacio) {
            return const _EstadoVacio();
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _Resumen(total: vm.totalGeneral, cantidad: vm.gastos.length),
              const SizedBox(height: 20),

              // totales por categoria
              if (vm.totalPorCategoria.isNotEmpty) ...[
                const Padding(
                  padding: EdgeInsets.only(left: 4, bottom: 8),
                  child: Text(
                    'Por categoría',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: TemaApp.textoOscuro,
                    ),
                  ),
                ),
                _ListaCategorias(totales: vm.totalPorCategoria),
                const SizedBox(height: 20),
              ],

              const Padding(
                padding: EdgeInsets.only(left: 4, bottom: 8),
                child: Text(
                  'Movimientos',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: TemaApp.textoOscuro,
                  ),
                ),
              ),

              ...vm.gastos.map((g) => _ItemGasto(gasto: g)),

              const SizedBox(height: 80), // espacio para que no tape el fab
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const PantallaAgregar()),
          );
        },
        backgroundColor: TemaApp.primario,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class _Resumen extends StatelessWidget {
  final double total;
  final int cantidad;

  const _Resumen({required this.total, required this.cantidad});

  @override
  Widget build(BuildContext context) {
    final fmt = NumberFormat.currency(locale: 'es_PE', symbol: 'S/ ');

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: TemaApp.primario,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Total gastado',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            fmt.format(total),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '$cantidad ${cantidad == 1 ? "registro" : "registros"}',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _ListaCategorias extends StatelessWidget {
  final Map<String, double> totales;

  const _ListaCategorias({required this.totales});

  @override
  Widget build(BuildContext context) {
    final fmt = NumberFormat.currency(locale: 'es_PE', symbol: 'S/ ');

    return Container(
      decoration: BoxDecoration(
        color: TemaApp.superficie,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: TemaApp.borde),
      ),
      child: Column(
        children: List.generate(totales.length, (i) {
          final entry = totales.entries.elementAt(i);
          final esUltimo = i == totales.length - 1;

          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              border: esUltimo
                  ? null
                  : const Border(
                bottom: BorderSide(color: TemaApp.borde),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  TemaApp.iconoCategoria(entry.key),
                  size: 18,
                  color: TemaApp.textoGris,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    entry.key,
                    style: const TextStyle(
                      fontSize: 14,
                      color: TemaApp.textoOscuro,
                    ),
                  ),
                ),
                Text(
                  fmt.format(entry.value),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: TemaApp.textoOscuro,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _ItemGasto extends StatelessWidget {
  final Gasto gasto;

  const _ItemGasto({required this.gasto});

  @override
  Widget build(BuildContext context) {
    final fmt = NumberFormat.currency(locale: 'es_PE', symbol: 'S/ ');
    final fmtFecha = DateFormat('dd MMM', 'es');

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: TemaApp.superficie,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PantallaDetalle(gasto: gasto),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              border: Border.all(color: TemaApp.borde),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: TemaApp.primarioSuave,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    TemaApp.iconoCategoria(gasto.categoria),
                    size: 20,
                    color: TemaApp.primario,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        gasto.nombre,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: TemaApp.textoOscuro,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${gasto.categoria} · ${fmtFecha.format(gasto.fechaRegistro)}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: TemaApp.textoGris,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  fmt.format(gasto.monto),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: TemaApp.textoOscuro,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EstadoVacio extends StatelessWidget {
  const _EstadoVacio();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.receipt_long_outlined,
              size: 64,
              color: TemaApp.textoMuyGris,
            ),
            const SizedBox(height: 16),
            const Text(
              'Aún no hay gastos',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: TemaApp.textoOscuro,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Agrega tu primer gasto con el botón +',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: TemaApp.textoGris,
              ),
            ),
          ],
        ),
      ),
    );
  }
}