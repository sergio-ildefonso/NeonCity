import 'dart:ui' show Canvas, Offset, Paint, Rect;

import 'package:bonfire/bonfire.dart';
import 'package:flutter/material.dart';

/// NPC estático visível no nível: silhueta vista de cima + indicador de fala.
/// Ao aproximar-se, o jogador pode falar e ver o diálogo.
class CityNpc extends GameDecoration with Sensor<Player> {
  final List<Say> dialog;
  final Color color;
  final Color colorInner;

  CityNpc({
    required super.position,
    required this.dialog,
    this.color = const Color(0xFF7C4DFF),
    this.colorInner = const Color(0xFFB388FF),
  }) : super(
          size: Vector2(32, 32),
        );

  bool _dialogShown = false;

  @override
  void onContact(Player component) {
    if (!_dialogShown) {
      _dialogShown = true;
      _showDialog();
    }
  }

  void _showDialog() {
    TalkDialog.show(
      gameRef.context,
      dialog,
      onClose: () => _dialogShown = false,
      dismissible: true,
    );
  }

  @override
  void render(Canvas canvas) {
    const w = 32.0, h = 32.0;
    final cx = w / 2, cy = h / 2;

    // Contorno para destacar no mapa (borda neon)
    canvas.drawCircle(
      Offset(cx, cy),
      15,
      Paint()
        ..color = color.withOpacity(0.4)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    // Ombros/tronco (vista de cima) – cor principal
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, cy), width: 20, height: 18),
      Paint()..color = color,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, cy), width: 16, height: 14),
      Paint()..color = colorInner,
    );

    // Cabeça (vista de cima)
    canvas.drawCircle(
      Offset(cx, cy),
      6,
      Paint()..color = colorInner.withOpacity(0.9),
    );
    canvas.drawCircle(
      Offset(cx, cy),
      4,
      Paint()..color = colorInner,
    );

    // Indicador "pode falar" – três pontos acima do NPC
    canvas.drawCircle(Offset(cx - 4, 6), 2, Paint()..color = colorInner);
    canvas.drawCircle(Offset(cx, 4), 2, Paint()..color = colorInner);
    canvas.drawCircle(Offset(cx + 4, 6), 2, Paint()..color = colorInner);
  }
}
