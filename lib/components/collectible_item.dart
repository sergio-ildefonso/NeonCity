import 'package:bonfire/bonfire.dart';
import 'package:flutter/material.dart';

import 'inventory_provider.dart';

/// Item coletável no chão: ao passar por cima, vai para o inventário via callback.
class CollectibleItem extends GameDecoration with Sensor<Player> {
  final ItemId itemId;
  final void Function(GameItem item)? onCollect;

  CollectibleItem({
    required super.position,
    required this.itemId,
    this.onCollect,
  }) : super(
          size: Vector2(24, 24),
        );

  @override
  void onContact(Player component) {
    _collect();
  }

  void _collect() {
    final item = GameItem.fromId(itemId);
    if (item == null) return;
    onCollect?.call(item);
    removeFromParent();
  }

  @override
  void render(Canvas canvas) {
    final color = _colorForItem;
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.x, size.y),
      Paint()..color = color,
    );
    canvas.drawRect(
      Rect.fromLTWH(4, 4, size.x - 8, size.y - 8),
      Paint()
        ..color = color.withOpacity(0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  Color get _colorForItem {
    switch (itemId) {
      case ItemId.dataChip:
        return const Color(0xFF4CAF50);
      case ItemId.neonBattery:
        return const Color(0xFFE040FB);
      case ItemId.accessCard:
        return const Color(0xFFFFC107);
    }
  }
}
