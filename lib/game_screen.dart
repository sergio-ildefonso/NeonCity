import 'package:bonfire/bonfire.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'components/collectible_item.dart';
import 'components/inventory_provider.dart';
import 'components/neon_player.dart';
import 'decoration/neon_city_map.dart';
import 'decoration/terminal.dart';
import 'npc/city_npc.dart';
import 'screens/main_menu_screen.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<InventoryProvider>(
        builder: (context, inventory, _) {
          return BonfireWidget(
            map: buildNeonCityMap(),
            player: NeonPlayer(position: Vector2(10 * 32, 20 * 32)),
            components: _buildComponents(context, inventory),
            cameraConfig: CameraConfig(
              zoom: 1.5,
              moveOnlyMapArea: true,
            ),
            backgroundColor: const Color(0xFF1A1A2E),
            playerControllers: [
              Joystick(
                directional: JoystickDirectional(
                  size: 120,
                  color: Colors.white.withOpacity(0.3),
                ),
                actions: [],
              ),
            ],
            overlayBuilderMap: {
              'inventory': (context, game) => _InventoryOverlay(inventory: inventory),
              'gameActions': (context, game) => _GameActionsOverlay(context: context),
            },
            initialActiveOverlays: const ['inventory', 'gameActions'],
          );
        },
      ),
    );
  }

  List<GameComponent> _buildComponents(
    BuildContext context,
    InventoryProvider inventory,
  ) {
    final list = List<GameComponent>.from(buildNeonCityComponents());

    list.addAll([
      CollectibleItem(
        position: Vector2(14 * 32, 10 * 32),
        itemId: ItemId.dataChip,
        onCollect: (item) => inventory.addItem(item),
      ),
      CollectibleItem(
        position: Vector2(32 * 32, 12 * 32),
        itemId: ItemId.neonBattery,
        onCollect: (item) => inventory.addItem(item),
      ),
      CollectibleItem(
        position: Vector2(24 * 32, 26 * 32),
        itemId: ItemId.accessCard,
        onCollect: (item) => inventory.addItem(item),
      ),
      // NPC 1 – Guia
      CityNpc(
        position: Vector2(16 * 32, 22 * 32),
        color: const Color(0xFF7C4DFF),
        colorInner: const Color(0xFFB388FF),
        dialog: [
          Say(
            text: [
              TextSpan(
                text: 'Bem-vindo à Neon City. Encontra o Cartão de Acesso e usa o Terminal.',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.95),
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ],
      ),
      // NPC 2 – Vendedor
      CityNpc(
        position: Vector2(16 * 32, 10 * 32),
        color: const Color(0xFF2E7D32),
        colorInner: const Color(0xFF4CAF50),
        dialog: [
          Say(
            text: [
              TextSpan(
                text: 'Olá! Sou o Kai. Vendo chips e baterias por aqui. Se encontrares algo no chão, guarda – pode ser útil.',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.95),
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ],
      ),
      // NPC 3 – Cidadão
      CityNpc(
        position: Vector2(24 * 32, 24 * 32),
        color: const Color(0xFF1565C0),
        colorInner: const Color(0xFF42A5F5),
        dialog: [
          Say(
            text: [
              TextSpan(
                text: 'A cidade está cada vez mais estranha. Dizem que o Terminal central guarda segredos. Precisas de um cartão especial para aceder.',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.95),
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ],
      ),
      // NPC 4 – Técnico / Hacker
      CityNpc(
        position: Vector2(16 * 32, 30 * 32),
        color: const Color(0xFF6A1B9A),
        colorInner: const Color(0xFFAB47BC),
        dialog: [
          Say(
            text: [
              TextSpan(
                text: 'Eu trabalho com dados. Se vires um chip no chão, não deixes para trás – há quem pague bem por isso.',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.95),
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ],
      ),
      // NPC 5 – Guarda
      CityNpc(
        position: Vector2(16 * 32, 34 * 32),
        color: const Color(0xFFBF360C),
        colorInner: const Color(0xFFFF5722),
        dialog: [
          Say(
            text: [
              TextSpan(
                text: 'Zona segura. Não causes problemas. O Terminal fica a nordeste – só entra quem tiver autorização.',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.95),
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ],
      ),
      // NPC 6 – Cidadã
      CityNpc(
        position: Vector2(38 * 32, 24 * 32),
        color: const Color(0xFF00838F),
        colorInner: const Color(0xFF26C6DA),
        dialog: [
          Say(
            text: [
              TextSpan(
                text: 'Já encontraste a bateria neon? Há uma perto dos edifícios do meio. Dá um toque diferente à noite.',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.95),
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ],
      ),
      Terminal(
        position: Vector2(28 * 32, 10 * 32),
        hasAccessCard: () => inventory.hasAccessCard,
      ),
    ]);

    return list;
  }
}

class _GameActionsOverlay extends StatelessWidget {
  final BuildContext overlayContext;

  const _GameActionsOverlay({required BuildContext context}) : overlayContext = context;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FilledButton.icon(
              onPressed: _saveGame,
              icon: const Icon(Icons.save_rounded, size: 20),
              label: const Text('Gravar'),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF2E7D32),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: _exitToMenu,
              icon: const Icon(Icons.exit_to_app_rounded, size: 20),
              label: const Text('Sair'),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF7C4DFF),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _saveGame() {
    ScaffoldMessenger.of(overlayContext).showSnackBar(
      const SnackBar(
        content: Text('Jogo gravado.'),
        backgroundColor: Color(0xFF2E7D32),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _exitToMenu() {
    Navigator.of(overlayContext).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const MainMenuScreen()),
      (route) => false,
    );
  }
}

class _InventoryOverlay extends StatelessWidget {
  final InventoryProvider inventory;

  const _InventoryOverlay({required this.inventory});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topRight,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.black54,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFF7C4DFF), width: 1),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Inventário',
                style: TextStyle(
                  color: const Color(0xFFB388FF),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 6),
              if (inventory.items.isEmpty)
                Text(
                  'Vazio',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 12,
                  ),
                )
              else
                ...inventory.items.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: Text(
                      '• ${item.name}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
