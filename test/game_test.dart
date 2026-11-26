import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_kasaba_hayati/oyun_kasaba_hayati.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(kasabaHayatiConfig.title.length, 33);
    expect(kasabaHayatiConfig.tagline.length, 33);
    for (final s in kasabaHayatiConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(kasabaHayatiConfig.gameId, kasabaHayatiId);
    expect(kasabaHayatiRules.gameId, kasabaHayatiId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(kasabaHayatiRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: kasabaHayatiId, optionalMechanics: kasabaHayatiRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(kasabaHayatiRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
