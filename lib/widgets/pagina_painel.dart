import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constantes.dart';
import '../controlador_painel.dart';
import 'barra_lateral.dart';
import 'barra_superior.dart';
import 'paleta_widgets.dart';
import 'painel_canvas.dart';

// Página principal que estrutura o layout do dashboard: barra lateral, paleta, e painel fixo (da direita)
class PaginaPainel extends StatelessWidget {
  const PaginaPainel({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CoresApp.fundo,
      body: Row(
        children: [
          const BarraLateral(),

          Consumer<ControladorPainel>(
            builder: (contexto, controlador, _) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                clipBehavior: Clip.hardEdge,
                decoration: const BoxDecoration(),
                width: controlador.paletaAberta
                    ? ConstantesGrid.larguraPaleta
                    : 0,
                child: ClipRect(
                  child: controlador.paletaAberta
                      ? const PaletaWidgets()
                      : const SizedBox.shrink(),
                ),
              );
            },
          ),

          Expanded(
            child: Column(
              children: [
                const BarraSuperior(),

                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [const Expanded(child: PainelCanvas())],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
