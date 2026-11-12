/// Лабораторна робота №3. Варіант 8.
///
/// Функція:   y = 12 - x / 3 + x^2
/// Цикл:      for
/// ДЗ1:       сума значень функції
/// ДЗ2:       діапазон задається у конструкторі, крок за замовчуванням 0.1,
///            змінюється методом setStep
void main() {
  final tabulation = Tabulation(from: -3, to: 3);

  // ДЗ02: крок за замовчуванням дорівнює 0.1.
  print('Default step: ${tabulation.step}');
  print('Range: [${tabulation.from}; ${tabulation.to}]');
  print('');

  // ДЗ02: крок можна змінити методом setStep.
  tabulation.setStep(0.5);

  final result = tabulation.run();

  print('');
  print(
    'Range after setStep: [${tabulation.from}; ${tabulation.to}], '
    'step: ${tabulation.step}',
  );
  print('Sum of function values: ${result.sum.toStringAsFixed(4)}');
}

/// Клас, який містить усю бізнес-логіку табулювання.
class Tabulation {
  Tabulation({required this.from, required this.to, double step = 0.1})
    : _step = step {
    if (to <= from) {
      throw ArgumentError('"to" must be greater than "from"');
    }
    if (step <= 0) {
      throw ArgumentError('"step" must be positive');
    }
  }

  final double from;
  final double to;
  double _step;

  double get step => _step;

  /// ДЗ02: зміна кроку табулювання.
  void setStep(double value) {
    if (value <= 0) {
      throw ArgumentError('"step" must be positive');
    }
    _step = value;
  }

  /// Варіант 8: y = 12 - x / 3 + x^2.
  double function(double x) => 12 - x / 3 + x * x;

  TabulationResult run() {
    final points = <TabulationPoint>[];

    // Варіант 8: табуляція виконується циклом for.
    final steps = ((to - from) / _step + 1e-9).floor() + 1;
    for (var i = 0; i < steps; i++) {
      final x = from + i * _step;
      final y = function(x);
      points.add(TabulationPoint(x, y));
      print(
        'x = ${x.toStringAsFixed(2)}, '
        'y = ${y.toStringAsFixed(4)}',
      );
    }

    return TabulationResult(points);
  }
}

class TabulationPoint {
  const TabulationPoint(this.x, this.y);

  final double x;
  final double y;
}

class TabulationResult {
  const TabulationResult(this.points);

  final List<TabulationPoint> points;

  /// ДЗ1: сума значень функції.
  double get sum => points.fold(0, (total, point) => total + point.y);

  double get min => points.map((p) => p.y).reduce((a, b) => a < b ? a : b);

  double get max => points.map((p) => p.y).reduce((a, b) => a > b ? a : b);
}
