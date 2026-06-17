import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constantes.dart';
import '../controlador_painel.dart';
import '../modelos.dart';
import 'paleta_widgets.dart';
import 'grid_fantasma.dart';
import 'widget_posicionado.dart';

// Canvas principal do dashboard: renderiza o grid, processa o arrastavel e exibe feedback visual de posicionamento.
class PainelCanvas extends StatefulWidget {
  const PainelCanvas({super.key});

  @override
  State<PainelCanvas> createState() => _PainelCanvasEstado();
}

class _PainelCanvasEstado extends State<PainelCanvas> {
  PosicaoGrid? _posicaoHover;
  DadosArraste? _dadosHover;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const padding = 32.0;
        final celulaTamanho =
            (constraints.maxWidth -
                padding -
                (ConstantesGrid.colunas - 1) * ConstantesGrid.espacamentoGrid) /
            ConstantesGrid.colunas;

        return Consumer<ControladorPainel>(
          builder: (contexto, controlador, _) {
            final linhas = controlador.linhaMaxima;
            final celula = celulaTamanho + ConstantesGrid.espacamentoGrid;
            final larguraCanvas =
                ConstantesGrid.colunas * celulaTamanho +
                (ConstantesGrid.colunas - 1) * ConstantesGrid.espacamentoGrid;
            final alturaCanvas =
                linhas * celulaTamanho +
                (linhas - 1) * ConstantesGrid.espacamentoGrid;

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: larguraCanvas,
                  height: alturaCanvas,
                  child: Stack(
                    children: [
                      GridFantasma(
                        linhasVisiveis: linhas,
                        celulaTamanho: celulaTamanho,
                      ),
                      ..._construirZonasSoltura(
                        controlador,
                        linhas,
                        celula,
                        celulaTamanho,
                      ),
                      if (_posicaoHover != null && _dadosHover != null)
                        _construirDestaqueHover(
                          controlador,
                          celula,
                          celulaTamanho,
                        ),
                      ...controlador.widgets.map(
                        (w) => WidgetPosicionado(
                          key: ValueKey(w.id),
                          widgetPainel: w,
                          celulaTamanho: celulaTamanho,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  // Constrói a grade invisível de DragTargets que intercepta os eventos de soltura.
  List<Widget> _construirZonasSoltura(
    ControladorPainel controlador,
    int linhas,
    double celula,
    double celulaTamanho,
  ) {
    final zonas = <Widget>[];
    for (int l = 0; l < linhas; l++) {
      for (int c = 0; c < ConstantesGrid.colunas; c++) {
        final posicao = PosicaoGrid(coluna: c, linha: l);
        zonas.add(
          Positioned(
            left: c * celula,
            top: l * celula,
            child: DragTarget<DadosArraste>(
              onWillAcceptWithDetails: (detalhes) {
                setState(() {
                  _posicaoHover = posicao;
                  _dadosHover = detalhes.data;
                });
                return true;
              },
              onLeave: (_) {
                setState(() {
                  _posicaoHover = null;
                  _dadosHover = null;
                });
              },
              onAcceptWithDetails: (detalhes) {
                final dados = detalhes.data;
                if (dados.idOrigem != null) {
                  controlador.mover(dados.idOrigem!, posicao);
                } else {
                  controlador.adicionar(dados.tamanho, posicao);
                }
                setState(() {
                  _posicaoHover = null;
                  _dadosHover = null;
                });
              },
              builder: (contexto, candidatos, rejeitados) {
                return SizedBox(width: celulaTamanho, height: celulaTamanho);
              },
            ),
          ),
        );
      }
    }
    return zonas;
  }

  // Constrói o destaque visual (verde/vermelho) da área de destino durante o arraste.
  Widget _construirDestaqueHover(
    ControladorPainel controlador,
    double celula,
    double celulaTamanho,
  ) {
    final posicao = _posicaoHover!;
    final dados = _dadosHover!;

    final valido = controlador.validarPosicao(
      posicao,
      dados.tamanho,
      ignorarId: dados.idOrigem,
    );

    final x = posicao.coluna * celula;
    final y = posicao.linha * celula;

    final cWidth =
        dados.tamanho.colunas * celulaTamanho +
        (dados.tamanho.colunas - 1) * ConstantesGrid.espacamentoGrid;
    final cHeight =
        dados.tamanho.linhas * celulaTamanho +
        (dados.tamanho.linhas - 1) * ConstantesGrid.espacamentoGrid;

    return Positioned(
      left: x,
      top: y,
      child: IgnorePointer(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: cWidth,
          height: cHeight,
          decoration: BoxDecoration(
            color: valido ? CoresApp.zonaValida : CoresApp.zonaInvalida,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: valido ? CoresApp.verdeClaro : CoresApp.vermelhoClaro,
              width: 2,
            ),
          ),
          child: Center(
            child: Icon(
              valido ? Icons.check_circle_outline_rounded : Icons.block_rounded,
              color: valido ? CoresApp.verdeClaro : CoresApp.vermelhoClaro,
              size: 32,
            ),
          ),
        ),
      ),
    );
  }
}
