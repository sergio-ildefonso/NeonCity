import 'dart:ui' as ui show Canvas, Image, Offset, Paint, PictureRecorder, Rect;

import 'package:bonfire/bonfire.dart';
import 'package:flame/extensions.dart';
import 'package:flutter/material.dart';

import '../decoration/neon_city_map.dart';

/// Personagem principal: jovem visto de cima (top-down). Movimento em 8 direções.
/// A posição é limitada aos limites do mapa (não sai da janela/mapa).
class NeonPlayer extends SimplePlayer {
  NeonPlayer({required super.position})
      : super(
          size: Vector2(32, 32),
          animation: _createPlaceholderAnimation(),
          speed: 140,
          initDirection: Direction.right,
        );

  @override
  void update(double dt) {
    super.update(dt);
    _clampToMapBounds();
  }

  void _clampToMapBounds() {
    final w = size.x;
    final h = size.y;
    double x = position.x;
    double y = position.y;
    x = x.clamp(0.0, mapWidth - w);
    y = y.clamp(0.0, mapHeight - h);
    if (x != position.x || y != position.y) {
      position.setValues(x, y);
    }
  }

  static SimpleDirectionAnimation _createPlaceholderAnimation() {
    return SimpleDirectionAnimation(
      idleRight: _humanSpriteAnimation(idle: true),
      runRight: _humanSpriteAnimation(idle: false),
      eightDirection: true,
    );
  }

  static Future<SpriteAnimation> _humanSpriteAnimation({required bool idle}) async {
    final img = await _createHumanTopDown(idle: idle);
    final sprite = Sprite(img);
    return SpriteAnimation.spriteList(
      [sprite],
      stepTime: 0.1,
    );
  }

  /// Jovem visto de cima: cabeça ao centro, ombros/tronco à volta.
  static Future<ui.Image> _createHumanTopDown({required bool idle}) async {
    const w = 32, h = 32;
    final cx = w / 2.0, cy = h / 2.0;
    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder);

    // Ombros/tronco (elipse vista de cima – camisola)
    canvas.drawOval(
      ui.Rect.fromCenter(center: ui.Offset(cx, cy), width: 22, height: 20),
      ui.Paint()..color = const Color(0xFF455A64),
    );
    // Contorno do tronco
    canvas.drawOval(
      ui.Rect.fromCenter(center: ui.Offset(cx, cy), width: 20, height: 18),
      ui.Paint()..color = const Color(0xFF546E7A),
    );

    // Cabeça (círculo ao centro – vista de cima)
    canvas.drawCircle(
      ui.Offset(cx, cy),
      7,
      ui.Paint()..color = const Color(0xFFE8D5C4),
    );
    // Cabelo (por cima da cabeça, vista de cima)
    canvas.drawCircle(
      ui.Offset(cx, cy - 0.5),
      6.5,
      ui.Paint()..color = const Color(0xFF2C1810),
    );
    // Pequeno brilho no cabelo (topo da cabeça)
    canvas.drawCircle(
      ui.Offset(cx - 1.5, cy - 2),
      2,
      ui.Paint()..color = const Color(0xFF3E2723),
    );

    final picture = recorder.endRecording();
    return picture.toImage(w, h);
  }
}
