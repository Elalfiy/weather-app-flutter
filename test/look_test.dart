import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/services/look.dart';

void main() {
  test('temperature text', () {
    expect(temp(23.6), '24°');
    expect(temp(null), '--');
  });

  test('clock pads hours and minutes', () {
    expect(clock(DateTime(2026, 12, 27, 7, 5)), '07:05');
  });
}
