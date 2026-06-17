import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constantes.dart';
import '../controlador_painel.dart';

// Barra lateral esquerda com logotipo e botão para abrir/fechar a paleta de componentes.
class BarraLateral extends StatelessWidget {
  const BarraLateral({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ConstantesGrid.larguraBarraLateral,
      decoration: const BoxDecoration(
        color: CoresApp.superficie,
        border: Border(right: BorderSide(color: CoresApp.linhaGrid, width: 1)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: CoresApp.acento.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.dashboard_rounded,
              color: CoresApp.acento,
              size: 24,
            ),
          ),
          const SizedBox(height: 24),
          Consumer<ControladorPainel>(
            builder: (context, controlador, _) {
              return _BotaoBarraLateral(
                icone: Icons.widgets_rounded,
                selecionado: controlador.paletaAberta,
                aoClicar: () {
                  controlador.alternarPaleta();
                },
              );
            },
          ),
          const Spacer(),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// Botão reutilizável da barra lateral com suporte a estado selecionado.
class _BotaoBarraLateral extends StatelessWidget {
  final IconData icone;
  final bool selecionado;
  final VoidCallback aoClicar;

  const _BotaoBarraLateral({
    required this.icone,
    this.selecionado = false,
    required this.aoClicar,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: aoClicar,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: selecionado
              ? CoresApp.acento.withValues(alpha: 0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icone,
          color: selecionado ? CoresApp.acento : CoresApp.textoTerciario,
          size: 22,
        ),
      ),
    );
  }
}
