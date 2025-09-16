import 'package:flame/game.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class IdleClickerGame extends FlameGame {
  // Reactive coin total (HUD listens to this)
  final ValueNotifier<int> coins = ValueNotifier<int>(0);

  // Tap strength
  int coinsPerTap = 1;

  // --- Upgrade config (Phase 1 baseline) ---
  static const int upgradeCost = 50; // cost for +1/tap

  SharedPreferences? _prefs;

  // Convenience: is the upgrade currently affordable?
  bool get canBuyUpgrade => coins.value >= upgradeCost;

  // Called by HUD TAP button
  void tap() {
    coins.value += coinsPerTap;
  }

  // Called by HUD UPGRADE button
  void buyUpgrade() {
    if (!canBuyUpgrade) return;
    coins.value -= upgradeCost;
    coinsPerTap += 1;
    _persist(); // save immediately after upgrading
  }

  Future<void> _persist() async {
    final p = _prefs;
    if (p != null) {
      await p.setInt('coins', coins.value);
      await p.setInt('coinsPerTap', coinsPerTap);
    }
  }

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    _prefs = await SharedPreferences.getInstance();

    coins.value = _prefs!.getInt('coins') ?? 0;
    coinsPerTap = _prefs!.getInt('coinsPerTap') ?? 1;

    // Auto-save whenever coins change (covers taps & spending)
    coins.addListener(_persist);
  }

  @override
  void onRemove() {
    coins.removeListener(_persist);
    coins.dispose();
    super.onRemove();
  }
}
