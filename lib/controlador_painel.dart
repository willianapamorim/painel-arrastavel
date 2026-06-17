import 'package:flutter/foundation.dart';
import 'modelos.dart';
import 'constantes.dart';

// Controlador de estado do painel. Gerencia os cards posicionados, valida colisões e controla a paleta.
class ControladorPainel extends ChangeNotifier {
  final List<WidgetPainel> _widgets = [];

  bool _paletaAberta = true;

  List<WidgetPainel> get widgets => List.unmodifiable(_widgets);
  bool get paletaAberta => _paletaAberta;

  int get linhaMaxima {
    if (_widgets.isEmpty) return 4;
    int max = 0;
    for (final w in _widgets) {
      final fim = w.posicao.linha + w.tamanho.linhas;
      if (fim > max) max = fim;
    }
    return max + 2;
  }

  void alternarPaleta() {
    _paletaAberta = !_paletaAberta;
    notifyListeners();
  }

  void fecharPaleta() {
    if (_paletaAberta) {
      _paletaAberta = false;
      notifyListeners();
    }
  }

  bool adicionar(TamanhoWidget tamanho, PosicaoGrid posicao) {
    if (!validarPosicao(posicao, tamanho)) return false;
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    _widgets.add(WidgetPainel(id: id, tamanho: tamanho, posicao: posicao));
    notifyListeners();
    return true;
  }

  void remover(String id) {
    _widgets.removeWhere((w) => w.id == id);
    notifyListeners();
  }

  bool mover(String id, PosicaoGrid novaPosicao) {
    final idx = _widgets.indexWhere((w) => w.id == id);
    if (idx == -1) return false;
    final w = _widgets[idx];
    if (!validarPosicao(novaPosicao, w.tamanho, ignorarId: id)) return false;
    _widgets[idx] = w.copyWith(posicao: novaPosicao);
    notifyListeners();
    return true;
  }

  bool validarPosicao(
    PosicaoGrid posicao,
    TamanhoWidget tamanho, {
    String? ignorarId,
  }) {
    if (posicao.coluna < 0 || posicao.linha < 0) return false;
    if (posicao.coluna + tamanho.colunas > ConstantesGrid.colunas) return false;

    final novasCelulas = _celulasOcupadas(posicao, tamanho);

    for (final w in _widgets) {
      if (w.id == ignorarId) continue;
      final celulasExistente = _celulasOcupadas(w.posicao, w.tamanho);
      for (final c in novasCelulas) {
        if (celulasExistente.contains(c)) return false;
      }
    }
    return true;
  }

  List<PosicaoGrid> _celulasOcupadas(
    PosicaoGrid posicao,
    TamanhoWidget tamanho,
  ) {
    final celulas = <PosicaoGrid>[];
    for (int c = 0; c < tamanho.colunas; c++) {
      for (int l = 0; l < tamanho.linhas; l++) {
        celulas.add(
          PosicaoGrid(coluna: posicao.coluna + c, linha: posicao.linha + l),
        );
      }
    }
    return celulas;
  }
}
