import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:provider/provider.dart';
import '../constantes.dart';
import '../controlador_painel.dart';
import '../modelos.dart';
import 'paleta_widgets.dart';

// Card posicionado no canvas
class WidgetPosicionado extends StatefulWidget {
  final WidgetPainel widgetPainel;
  final double celulaTamanho;

  const WidgetPosicionado({
    super.key,
    required this.widgetPainel,
    required this.celulaTamanho,
  });

  @override
  State<WidgetPosicionado> createState() => _WidgetPosicionadoEstado();
}

class _WidgetPosicionadoEstado extends State<WidgetPosicionado> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final col = widget.widgetPainel.posicao.coluna;
    final lin = widget.widgetPainel.posicao.linha;

    final celulaTamanho = widget.celulaTamanho;
    final celula = celulaTamanho + ConstantesGrid.espacamentoGrid;

    final left = col * celula;
    final top = lin * celula;

    final wWidth =
        widget.widgetPainel.tamanho.colunas * celulaTamanho +
        (widget.widgetPainel.tamanho.colunas - 1) *
            ConstantesGrid.espacamentoGrid;
    final wHeight =
        widget.widgetPainel.tamanho.linhas * celulaTamanho +
        (widget.widgetPainel.tamanho.linhas - 1) *
            ConstantesGrid.espacamentoGrid;

    final dados = DadosArraste(
      tamanho: widget.widgetPainel.tamanho,
      idOrigem: widget.widgetPainel.id,
    );

    final card = _construirCardVisual(widget.widgetPainel.tamanho);

    Widget conteudo = MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(width: wWidth, height: wHeight, child: card),
          ),
          if (_hover)
            Positioned(
              top: -6,
              right: -6,
              child: GestureDetector(
                onTap: () {
                  context.read<ControladorPainel>().remover(
                    widget.widgetPainel.id,
                  );
                },
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    color: CoresApp.vermelhoClaro,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: Colors.black38, blurRadius: 4),
                    ],
                  ),
                  child: const Icon(
                    Icons.close_rounded,
                    color: Colors.white,
                    size: 14,
                  ),
                ),
              ),
            ),
        ],
      ),
    );

    Widget arrastavel;
    if (kIsWeb) {
      arrastavel = Draggable<DadosArraste>(
        data: dados,
        feedback: Material(
          color: Colors.transparent,
          child: Opacity(
            opacity: 0.8,
            child: SizedBox(width: wWidth, height: wHeight, child: card),
          ),
        ),
        childWhenDragging: Opacity(opacity: 0.3, child: conteudo),
        child: conteudo,
      );
    } else {
      arrastavel = LongPressDraggable<DadosArraste>(
        data: dados,
        feedback: Material(
          color: Colors.transparent,
          child: Opacity(
            opacity: 0.8,
            child: SizedBox(width: wWidth, height: wHeight, child: card),
          ),
        ),
        childWhenDragging: Opacity(opacity: 0.3, child: conteudo),
        child: conteudo,
      );
    }

    return Positioned(left: left, top: top, child: arrastavel);
  }

  // Constrói o visual do card com cor baseado na dimensão.
  Widget _construirCardVisual(TamanhoWidget t) {
    final cor = obterCorTema(t);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [cor, cor.withValues(alpha: 0.75)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Center(
        child: Text(
          'Card ${t.label}',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
