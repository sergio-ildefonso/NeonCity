import 'package:bonfire/bonfire.dart';
import 'package:flutter/material.dart';

import '../components/inventory_provider.dart';

/// Local de uso: Terminal. Se o jogador tiver o item específico (Cartão de Acesso),
/// ao interagir mostra "Acesso Autorizado".
class Terminal extends GameDecoration with Sensor<Player> {
  final bool Function() hasAccessCard;

  Terminal({
    required super.position,
    required this.hasAccessCard,
  }) : super(
          size: Vector2(40, 36),
        );

  bool _messageShown = false;

  @override
  void onContact(Player component) {
    if (!_messageShown) {
      if (hasAccessCard()) {
        _messageShown = true;
        _showAuthorized();
      } else {
        _showDenied();
      }
    }
  }

  void _showAuthorized() {
    final ctx = gameRef.context;
    if (ctx == null) return;
    TalkDialog.show(
      ctx,
      [
        Say(
          text: [
            TextSpan(
              text: 'Acesso Autorizado.',
              style: TextStyle(
                color: const Color(0xFF00E676),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
      onClose: () => _messageShown = false,
      dismissible: true,
    );
  }

  void _showDenied() {
    final ctx = gameRef.context;
    if (ctx == null) return;
    TalkDialog.show(
      ctx,
      [
        Say(
          text: [
            TextSpan(
              text: 'Acesso negado. Necessário Cartão de Acesso.',
              style: TextStyle(color: const Color(0xFFFF5252), fontSize: 16),
            ),
          ],
        ),
      ],
      dismissible: true,
    );
  }

  @override
  void render(Canvas canvas) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.x, size.y),
      Paint()..color = const Color(0xFF1A237E),
    );
    canvas.drawRect(
      Rect.fromLTWH(4, 4, size.x - 8, size.y - 8),
      Paint()..color = const Color(0xFF3949AB),
    );
    canvas.drawRect(
      Rect.fromLTWH(10, 10, size.x - 20, 8),
      Paint()..color = const Color(0xFF00E676),
    );
  }
}
