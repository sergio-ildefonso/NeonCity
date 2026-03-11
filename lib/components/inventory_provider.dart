import 'package:flutter/foundation.dart';

/// IDs de itens do jogo
enum ItemId {
  dataChip,
  neonBattery,
  accessCard,
}

/// Modelo de um item coletável
class GameItem {
  final ItemId id;
  final String name;
  final String description;

  const GameItem({
    required this.id,
    required this.name,
    required this.description,
  });

  static const dataChip = GameItem(
    id: ItemId.dataChip,
    name: 'Chip de Dados',
    description: 'Um chip com dados encriptados.',
  );

  static const neonBattery = GameItem(
    id: ItemId.neonBattery,
    name: 'Bateria Neon',
    description: 'Fonte de energia para dispositivos neon.',
  );

  static const accessCard = GameItem(
    id: ItemId.accessCard,
    name: 'Cartão de Acesso',
    description: 'Permite acesso ao Terminal da cidade.',
  );

  static GameItem? fromId(ItemId id) {
    switch (id) {
      case ItemId.dataChip:
        return dataChip;
      case ItemId.neonBattery:
        return neonBattery;
      case ItemId.accessCard:
        return accessCard;
    }
  }
}

/// Gerencia o inventário em memória (ChangeNotifier)
class InventoryProvider extends ChangeNotifier {
  final List<GameItem> _items = [];

  List<GameItem> get items => List.unmodifiable(_items);

  void addItem(GameItem item) {
    _items.add(item);
    notifyListeners();
  }

  void removeItem(ItemId id) {
    _items.removeWhere((i) => i.id == id);
    notifyListeners();
  }

  bool hasItem(ItemId id) {
    return _items.any((i) => i.id == id);
  }

  bool get hasAccessCard => hasItem(ItemId.accessCard);
}
