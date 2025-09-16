import 'package:flutter/material.dart';
import '../game/idle_clicker_game.dart';

class HudOverlay extends StatelessWidget {
  final IdleClickerGame game;
  const HudOverlay({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Top: Coins + Per-Tap
              ValueListenableBuilder<int>(
                valueListenable: game.coins,
                builder: (_, value, __) {
                  return Column(
                    children: [
                      Text(
                        'Coins: $value',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Per Tap: ${game.coinsPerTap}',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  );
                },
              ),

              const Spacer(),

              // Upgrade button (enabled only if affordable)
              ValueListenableBuilder<int>(
                valueListenable: game.coins,
                builder: (_, value, __) {
                  final canBuy = value >= IdleClickerGame.upgradeCost;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: canBuy ? game.buyUpgrade : null,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          'Upgrade (+1/tap) — ${IdleClickerGame.upgradeCost} coins',
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  );
                },
              ),

              // Big TAP button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: game.tap,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'TAP',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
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
