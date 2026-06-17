import 'package:flutter/material.dart';

// Define as dimensões, espaçamentos e breakpoints do grid.
class ConstantesGrid {
  ConstantesGrid._();

  static const int colunas = 4;
  static const double larguraBarraLateral = 60.0;
  static const double alturaBarraSuperior = 64.0;
  static const double espacamentoGrid = 8.0;
  static const double larguraPaleta = 220.0;

  static double obterTamanhoCelula(BuildContext context) {
    final largura = MediaQuery.sizeOf(context).width;
    return largura < 1000 ? 180.0 : 240.0;
  }
}

// Paleta de cores do aplicativo.
class CoresApp {
  CoresApp._();

  static const Color fundo = Color(0xFF13131A);
  static const Color superficie = Color(0xFF1C1C24);
  static const Color superficieClara = Color(0xFF252532);
  static const Color cartao = Color(0xFF222230);
  static const Color acento = Color(0xFF6366F1);
  static const Color acentoSecundario = Color(0xFF06B6D4);
  static const Color textoPrimario = Color(0xFFFFFFFF);
  static const Color textoSecundario = Color(0xFF94A3B8);
  static const Color textoTerciario = Color(0xFF64748B);
  static const Color linhaGrid = Color(0x0FFFFFFF);
  static const Color zonaValida = Color(0x2210B981);
  static const Color zonaInvalida = Color(0x22EF4444);
  static const Color verdeClaro = Color(0xFF10B981);
  static const Color vermelhoClaro = Color(0xFFEF4444);
}
