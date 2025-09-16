import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'game/idle_clicker_game.dart';
import 'ui/hud_overlay.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final game = IdleClickerGame();

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GameWidget(
        game: game,
        overlayBuilderMap: {
          'Hud': (context, game) => HudOverlay(game: game as IdleClickerGame),
        },
        initialActiveOverlays: const ['Hud'],
      ),
    ),
  );
}