# Neon City

RPG 2D top-down em Flutter com o package [Bonfire](https://pub.dev/packages/bonfire).

## Executar

```bash
flutter pub get
flutter run
```

## Estrutura

- **lib/main.dart** – App com Provider para o inventário
- **lib/game_screen.dart** – Ecrã do jogo (BonfireWidget, joystick, overlay do inventário)
- **lib/components/** – Jogador (`neon_player.dart`), itens coletáveis (`collectible_item.dart`), `inventory_provider.dart`
- **lib/decoration/** – Mapa (`neon_city_map.dart`), Terminal (`terminal.dart`)
- **lib/npc/** – NPC com diálogo (`city_npc.dart`)

## Mecânicas

- **Visão:** Top-down; movimento em 8 direções com animações idle/run.
- **Mapa:** Cidade com chão (asfalto/neon) e paredes/edifícios com colisão.
- **Itens:** Chip de Dados, Bateria Neon e Cartão de Acesso; ao passar por cima são recolhidos e guardados no inventário (lista em memória).
- **NPC:** Personagem estático que, ao ser abordado, mostra um balão de diálogo (TalkDialog).
- **Terminal:** Se o jogador tiver o Cartão de Acesso, ao contactar o Terminal aparece "Acesso Autorizado"; caso contrário, "Acesso negado".

## Controlos

- **Joystick** (canto inferior esquerdo) para mover o personagem.
- Itens são recolhidos automaticamente ao passar por cima.
- NPC e Terminal disparam o diálogo ao contacto.

## Dependências

- `bonfire` ^3.16.1
- `flame` ^1.18.0
- `provider` ^6.1.2
