import 'package:flutter/material.dart';
import '../constantes.dart';

// Desenha as linhas tracejadas do grid de fundo do painel usando CustomPainter.
class PintorGridFantasma extends CustomPainter {
  final int colunas;
  final int linhasVisiveis;
  final double tamanhoCelula;

  PintorGridFantasma({
    required this.colunas,
    required this.linhasVisiveis,
    required this.tamanhoCelula,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final pincel = Paint()
      ..color = CoresApp.linhaGrid
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    final celula = tamanhoCelula + ConstantesGrid.espacamentoGrid;

    for (int l = 0; l < linhasVisiveis; l++) {
      for (int c = 0; c < colunas; c++) {
        final x = c * celula;
        final y = l * celula;

        _desenharRRectPontilhado(
          canvas,
          pincel,
          Rect.fromLTWH(x, y, tamanhoCelula, tamanhoCelula),
          16.0,
        );
      }
    }
  }

  // Desenha um retângulo com cantos arredondados pontilhado no Canvas.
  void _desenharRRectPontilhado(
    Canvas canvas,
    Paint pincel,
    Rect retangulo,
    double raio,
  ) {
    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(retangulo, Radius.circular(raio)));
    
    final pathPontilhado = Path();
    const comprimentoTraco = 4.0;
    const espacoTraco = 4.0;

    for (final metrica in path.computeMetrics()) {
      double percorrido = 0.0;
      while (percorrido < metrica.length) {
        final fimTraco =
            (percorrido + comprimentoTraco).clamp(0.0, metrica.length);
        pathPontilhado.addPath(
          metrica.extractPath(percorrido, fimTraco),
          Offset.zero,
        );
        percorrido += comprimentoTraco + espacoTraco;
      }
    }
    canvas.drawPath(pathPontilhado, pincel);
  }

  @override
  bool shouldRepaint(covariant PintorGridFantasma oldDelegate) {
    return colunas != oldDelegate.colunas ||
        linhasVisiveis != oldDelegate.linhasVisiveis ||
        tamanhoCelula != oldDelegate.tamanhoCelula;
  }
}

class GridFantasma extends StatelessWidget {
  final int linhasVisiveis;
  final double celulaTamanho;

  const GridFantasma({
    super.key,
    required this.linhasVisiveis,
    required this.celulaTamanho,
  });

  @override
  Widget build(BuildContext context) {
    final largura =
        ConstantesGrid.colunas * celulaTamanho +
        (ConstantesGrid.colunas - 1) * ConstantesGrid.espacamentoGrid;
    final altura =
        linhasVisiveis * celulaTamanho +
        (linhasVisiveis - 1) * ConstantesGrid.espacamentoGrid;

    return CustomPaint(
      size: Size(largura, altura),
      painter: PintorGridFantasma(
        colunas: ConstantesGrid.colunas,
        linhasVisiveis: linhasVisiveis,
        tamanhoCelula: celulaTamanho,
      ),
    );
  }
}
