import 'package:bonfire/bonfire.dart';
import 'package:flutter/material.dart';

/// Dimensões do mapa (50x40 tiles)
const double mapWidth = 50 * 32.0;   // 1600
const double mapHeight = 40 * 32.0; // 1280
const double tileSize = 32.0;

/// Tipos de terreno para desenho: 0=asfalto, 1=parede, 2=estrada, 3=passeio
const int _ground = 0, _wall = 1, _road = 2, _sidewalk = 3;

WorldMap buildNeonCityMap() {
  return WorldMap.empty(size: Vector2(mapWidth, mapHeight));
}

List<GameComponent> buildNeonCityComponents() {
  final collision = _buildCollisionMatrix();
  final terrain = _buildTerrainMatrix(collision);
  final list = <GameComponent>[
    _NeonCityBackground(terrain: terrain),
  ];
  for (var y = 0; y < collision.length; y++) {
    for (var x = 0; x < collision[y].length; x++) {
      if (collision[y][x] == 1) {
        list.add(_WallDecoration(
          position: Vector2(x * tileSize, y * tileSize),
          size: Vector2(tileSize, tileSize),
        ));
      }
    }
  }
  return list;
}

/// Constrói matriz de terreno com estrada e passeio à volta dos edifícios.
List<List<int>> _buildTerrainMatrix(List<List<int>> collision) {
  const w = 50, h = 40;
  final t = List.generate(h, (y) => List<int>.from(collision[y]));

  // Estradas: faixas horizontais e verticais entre blocos de edifícios
  for (var y = 0; y < h; y++) {
    for (var x = 0; x < w; x++) {
      if (t[y][x] == _wall) continue;
      // Faixas horizontais (ruas entre filas de prédios)
      if (y >= 9 && y <= 13 || y >= 23 && y <= 27) {
        t[y][x] = _road;
        continue;
      }
      // Faixas verticais (ruas entre colunas de prédios)
      if (x >= 11 && x <= 17 || x >= 27 && x <= 33) {
        t[y][x] = _road;
      }
    }
  }

  // Passeio: um tile à volta de cada edifício (onde não for parede nem estrada)
  for (var y = 0; y < h; y++) {
    for (var x = 0; x < w; x++) {
      if (t[y][x] != _ground && t[y][x] != _road) continue;
      bool nextToWall = false;
      for (var dy = -1; dy <= 1 && !nextToWall; dy++) {
        for (var dx = -1; dx <= 1 && !nextToWall; dx++) {
          final ny = y + dy, nx = x + dx;
          if (ny >= 0 && ny < h && nx >= 0 && nx < w && collision[ny][nx] == _wall) {
            nextToWall = true;
          }
        }
      }
      if (nextToWall && t[y][x] == _ground) t[y][x] = _sidewalk;
    }
  }

  return t;
}

List<List<int>> _buildCollisionMatrix() {
  const w = 50, h = 40;
  final m = List.generate(h, (_) => List.filled(w, 0));
  // Bordas
  for (var x = 0; x < w; x++) {
    m[0][x] = 1;
    m[h - 1][x] = 1;
  }
  for (var y = 0; y < h; y++) {
    m[y][0] = 1;
    m[y][w - 1] = 1;
  }
  // Blocos de edifícios (mais espalhados na área maior)
  for (var y = 2; y <= 8; y++) {
    for (var x = 2; x <= 10; x++) {
      m[y][x] = 1;
    }
  }
  for (var y = 2; y <= 8; y++) {
    for (var x = 18; x <= 26; x++) {
      m[y][x] = 1;
    }
  }
  for (var y = 2; y <= 8; y++) {
    for (var x = 34; x <= 42; x++) {
      m[y][x] = 1;
    }
  }
  for (var y = 14; y <= 22; y++) {
    for (var x = 4; x <= 14; x++) {
      m[y][x] = 1;
    }
  }
  for (var y = 14; y <= 22; y++) {
    for (var x = 22; x <= 30; x++) {
      m[y][x] = 1;
    }
  }
  for (var y = 14; y <= 22; y++) {
    for (var x = 36; x <= 46; x++) {
      m[y][x] = 1;
    }
  }
  for (var y = 28; y <= 36; y++) {
    for (var x = 2; x <= 12; x++) {
      m[y][x] = 1;
    }
  }
  for (var y = 28; y <= 36; y++) {
    for (var x = 20; x <= 32; x++) {
      m[y][x] = 1;
    }
  }
  for (var y = 28; y <= 36; y++) {
    for (var x = 38; x <= 48; x++) {
      m[y][x] = 1;
    }
  }
  return m;
}

/// Desenha o chão da cidade: asfalto, estrada e passeio à volta dos edifícios.
class _NeonCityBackground extends GameComponent {
  final List<List<int>> terrain;

  _NeonCityBackground({required this.terrain});

  static const _asphalt = Color(0xFF2A2A3A);
  static const _roadColor = Color(0xFF1E1E2E);
  static const _sidewalkColor = Color(0xFFF5F5F5);
  static const _line = Color(0xFF4A4A6A);
  static const _roadLine = Color(0xFF5A5A7A);

  @override
  void render(Canvas canvas) {
    final linePaint = Paint()
      ..color = _line
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    final ts = tileSize;
    for (var ty = 0; ty < terrain.length; ty++) {
      for (var tx = 0; tx < terrain[ty].length; tx++) {
        final x = tx * ts, y = ty * ts;
        switch (terrain[ty][tx]) {
          case _road:
            canvas.drawRect(Rect.fromLTWH(x, y, ts, ts), Paint()..color = _roadColor);
            // Linha central da estrada (traço)
            if (tx % 2 == 0) {
              canvas.drawRect(
                Rect.fromLTWH(x + ts / 2 - 1, y, 2, ts),
                Paint()..color = _roadLine.withOpacity(0.6),
              );
            }
            break;
          case _sidewalk:
            canvas.drawRect(
              Rect.fromLTWH(x, y, ts, ts),
              Paint()..color = _sidewalkColor,
            );
            // Borda do passeio
            canvas.drawRect(
              Rect.fromLTWH(x + 1, y + 1, ts - 2, ts - 2),
              Paint()
                ..color = const Color(0xFFE0E0E0)
                ..style = PaintingStyle.stroke
                ..strokeWidth = 1,
            );
            break;
          default:
            canvas.drawRect(
              Rect.fromLTWH(x, y, ts, ts),
              Paint()..color = _asphalt,
            );
        }
      }
    }

    // Grelha suave por cima
    for (var x = 0.0; x <= mapWidth; x += ts) {
      canvas.drawLine(Offset(x, 0), Offset(x, mapHeight), linePaint);
    }
    for (var y = 0.0; y <= mapHeight; y += ts) {
      canvas.drawLine(Offset(0, y), Offset(mapWidth, y), linePaint);
    }
  }
}

/// Parede/edifício com colisão
class _WallDecoration extends GameDecorationWithCollision {
  _WallDecoration({required super.position, required super.size})
      : super(
          collisions: [RectangleHitbox(size: Vector2(tileSize, tileSize))],
        );

  @override
  void render(Canvas canvas) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.x, size.y),
      Paint()..color = const Color(0xFF1A1A2E),
    );
    canvas.drawRect(
      Rect.fromLTWH(2, 2, size.x - 4, size.y - 4),
      Paint()..color = const Color(0xFF252540),
    );
  }
}
