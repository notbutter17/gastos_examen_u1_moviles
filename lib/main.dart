// lib/main.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'viewmodels/gasto_viewmodel.dart';
import 'screens/pantalla_principal.dart';
import 'utils/tema.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('es', null);

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(const AplicacionGastos());
}

class AplicacionGastos extends StatelessWidget {
  const AplicacionGastos({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GastoViewModel(),
      child: MaterialApp(
        title: 'Mis Gastos',
        debugShowCheckedModeBanner: false,
        theme: TemaApp.tema,
        home: const PantallaPrincipal(),
      ),
    );
  }
}
