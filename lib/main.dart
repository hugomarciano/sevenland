import 'package:flame/game.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(GameWidget(game: MyGame()));
}

class MyGame extends FlameGame {
  @override
  Future<void> onLoad() async {
    // Add a simple player component (rectangle for now, can be replaced with sprite)
    add(Player()..position = size / 2);
  }
}

class Player extends PositionComponent {
  @override
  void render(Canvas canvas) {
    canvas.drawRect(
      Rect.fromCenter(center: Offset.zero, width: 50, height: 50),
      Paint()..color = Colors.blue,
    );
  }
}
