// Define os modelos de dados do painel
enum TamanhoWidget {
  pequeno,
  pequenoLargo,
  pequenoAlto,
  medio,
  medioLargo,
  grandeLargo,
  grande,
  larguraTotal,
}

extension TamanhoWidgetExtensao on TamanhoWidget {
  int get colunas {
    switch (this) {
      case TamanhoWidget.pequeno:
      case TamanhoWidget.pequenoAlto:
        return 1;
      case TamanhoWidget.pequenoLargo:
      case TamanhoWidget.medio:
        return 2;
      case TamanhoWidget.medioLargo:
      case TamanhoWidget.grande:
        return 3;
      case TamanhoWidget.grandeLargo:
      case TamanhoWidget.larguraTotal:
        return 4;
    }
  }

  int get linhas {
    switch (this) {
      case TamanhoWidget.pequeno:
      case TamanhoWidget.pequenoLargo:
      case TamanhoWidget.medioLargo:
      case TamanhoWidget.grandeLargo:
        return 1;
      case TamanhoWidget.pequenoAlto:
      case TamanhoWidget.medio:
      case TamanhoWidget.grande:
      case TamanhoWidget.larguraTotal:
        return 2;
    }
  }

  String get label {
    return '${colunas}x$linhas';
  }
}

class PosicaoGrid {
  final int coluna;
  final int linha;

  const PosicaoGrid({required this.coluna, required this.linha});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PosicaoGrid && coluna == other.coluna && linha == other.linha;

  @override
  int get hashCode => coluna.hashCode ^ linha.hashCode;

  @override
  String toString() => 'PosicaoGrid(coluna: $coluna, linha: $linha)';
}

// Representa um card posicionado no dashboard, com ID, tamanho e posição.
class WidgetPainel {
  final String id;
  final TamanhoWidget tamanho;
  final PosicaoGrid posicao;

  const WidgetPainel({
    required this.id,
    required this.tamanho,
    required this.posicao,
  });

  WidgetPainel copyWith({
    String? id,
    TamanhoWidget? tamanho,
    PosicaoGrid? posicao,
  }) {
    return WidgetPainel(
      id: id ?? this.id,
      tamanho: tamanho ?? this.tamanho,
      posicao: posicao ?? this.posicao,
    );
  }
}
