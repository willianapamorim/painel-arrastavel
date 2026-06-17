import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'constantes.dart';
import 'controlador_painel.dart';
import 'widgets/pagina_painel.dart';

// Ponto de entrada do app
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AppPainel());
}

class AppPainel extends StatelessWidget {
  const AppPainel({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ControladorPainel(),
      child: MaterialApp(
        title: 'Painel Arrastável',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: CoresApp.fundo,
          primaryColor: CoresApp.acento,
          colorScheme: const ColorScheme.dark(
            primary: CoresApp.acento,
            secondary: CoresApp.acentoSecundario,
            surface: CoresApp.superficie,
            onSurface: CoresApp.textoPrimario,
          ),
          textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme)
              .apply(
                bodyColor: CoresApp.textoPrimario,
                displayColor: CoresApp.textoPrimario,
              ),
        ),
        home: const PaginaPainel(),
      ),
    );
  }
}
