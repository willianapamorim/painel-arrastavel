import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constantes.dart';
import '../controlador_painel.dart';
import '../modelos.dart';

// Paleta lateral com todos os formatos de card arrastáveis para o canvas.
class PaletaWidgets extends StatelessWidget {
  const PaletaWidgets({super.key});

  static const List<TamanhoWidget> _tamanhos = TamanhoWidget.values;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ConstantesGrid.larguraPaleta,
      decoration: BoxDecoration(
        color: CoresApp.superficie,
        border: const Border(
          right: BorderSide(color: CoresApp.linhaGrid, width: 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Icon(
                  Icons.widgets_rounded,
                  color: CoresApp.acento,
                  size: 20,
                ),
                const SizedBox(width: 8),
                const Text(
                  'Componentes',
                  style: TextStyle(
                    color: CoresApp.textoPrimario,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                InkWell(
                  onTap: () {
                    context.read<ControladorPainel>().fecharPaleta();
                  },
                  child: const Icon(
                    Icons.close,
                    color: CoresApp.textoTerciario,
                    size: 18,
                  ),
                ),
              ],
            ),
          ),
          const Divider(color: CoresApp.linhaGrid, height: 1),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _tamanhos.length,
              itemBuilder: (contexto, indice) {
                final tamanho = _tamanhos[indice];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: ItemArrastavelPaleta(tamanho: tamanho),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Item arrastável da paleta
class ItemArrastavelPaleta extends StatelessWidget {
  final TamanhoWidget tamanho;

  const ItemArrastavelPaleta({super.key, required this.tamanho});

  @override
  Widget build(BuildContext context) {
    final label = 'Card ${tamanho.label}';
    final dados = DadosArraste(tamanho: tamanho);
    final dimensao = _calcularTamanhoWidget(tamanho, context);

    final filho = _construirConteudo();
    final feedback = _construirFeedback(dimensao, label);

    return Draggable<DadosArraste>(
      data: dados,
      feedback: feedback,
      childWhenDragging: Opacity(opacity: 0.4, child: filho),
      child: filho,
    );
  }

  Size _calcularTamanhoWidget(TamanhoWidget t, BuildContext context) {
    final celula = ConstantesGrid.obterTamanhoCelula(context);
    final espaco = ConstantesGrid.espacamentoGrid;
    return Size(
      t.colunas * celula + (t.colunas - 1) * espaco,
      t.linhas * celula + (t.linhas - 1) * espaco,
    );
  }

  Widget _construirConteudo() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: CoresApp.superficieClara,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: CoresApp.linhaGrid),
      ),
      child: Text(
        'Card ${tamanho.label}',
        style: const TextStyle(
          color: CoresApp.textoPrimario,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _construirFeedback(Size dimensao, String label) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: dimensao.width,
        height: dimensao.height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              obterCorTema(tamanho),
              obterCorTema(tamanho).withValues(alpha: 0.7),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

class DadosArraste {
  final TamanhoWidget tamanho;
  final String? idOrigem;

  const DadosArraste({required this.tamanho, this.idOrigem});
}

Color obterCorTema(TamanhoWidget t) {
  switch (t) {
    case TamanhoWidget.pequeno:
      return const Color(0xFF8B5CF6);
    case TamanhoWidget.pequenoLargo:
      return const Color(0xFF10B981);
    case TamanhoWidget.pequenoAlto:
      return const Color(0xFFF59E0B);
    case TamanhoWidget.medio:
      return const Color(0xFFEF4444);
    case TamanhoWidget.medioLargo:
      return const Color(0xFF3B82F6);
    case TamanhoWidget.grande:
      return const Color(0xFFEC4899);
    case TamanhoWidget.grandeLargo:
      return const Color(0xFF06B6D4);
    case TamanhoWidget.larguraTotal:
      return const Color(0xFF84CC16);
  }
}
