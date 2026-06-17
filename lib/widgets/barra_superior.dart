import 'package:flutter/material.dart';
import '../constantes.dart';

// Barra superior com título e ícone do painel.
class BarraSuperior extends StatelessWidget {
  const BarraSuperior({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: ConstantesGrid.alturaBarraSuperior,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        color: CoresApp.fundo,
        border: Border(bottom: BorderSide(color: CoresApp.linhaGrid, width: 1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: CoresApp.acento.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.grid_view_rounded,
              color: CoresApp.acento,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          const Text(
            'Painel Arrastável',
            style: TextStyle(
              color: CoresApp.textoPrimario,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
