/// Лабораторна робота №2. Варіант 8.
///
/// Функція:      y = 16 / x^2
/// Діапазон:     (-2; 3]
/// Крок:         0.5
/// Цикл:         while
/// Додаткове:    середнє арифметичне значень функції
void main() {
  const valueFrom = -2.0;
  const valueTo = 3.0;
  const step = 0.5;

  print('y = 16 / x^2');
  print('range: ($valueFrom; $valueTo], step: $step');
  print('');

  var x = valueFrom + step; // ліва межа відкрита: x > -2
  var index = 1;
  var count = 0;
  var sum = 0.0;
  var skippedZero = false;

  // Варіант 8: табуляція виконується циклом while.
  while (x <= valueTo + 1e-9) {
    if (x.abs() < 1e-9) {
      // У точці x = 0 функція 16 / x^2 не визначена.
      print('x = 0.0 -> y is undefined (division by zero), skipped');
      skippedZero = true;
    } else {
      final y = 16 / (x * x);
      print('x = ${x.toStringAsFixed(2)}, y = ${y.toStringAsFixed(4)}');
      sum += y;
      count++;
    }

    index++;
    x = valueFrom + step * index; // уникаємо накопичення похибки
  }

  final average = count == 0 ? double.nan : sum / count;

  print('');
  if (skippedZero) {
    print(
      'Note: x = 0 is inside the range, but y = 16 / x^2 is undefined there.',
    );
  }
  print('Number of defined values: $count');
  print('Sum of values:             ${sum.toStringAsFixed(4)}');
  print('Arithmetic mean:           ${average.toStringAsFixed(4)}');
}
