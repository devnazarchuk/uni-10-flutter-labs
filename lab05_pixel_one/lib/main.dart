import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Варіант 8:
// цифра 1, піксель 50x50, жовтий колір, рамка 1 px сіра, radius 10.
const _pixelSize = 50.0;
const _bgColor = Colors.yellow;
const _borderColor = Colors.grey;
const _borderWidth = 1.0;
const _borderRadius = 10.0;

/// Піксельний малюнок цифри 1 у сітці 5x7.
const _digitOne = <String>[
  '..X..',
  '.XX..',
  '..X..',
  '..X..',
  '..X..',
  '..X..',
  '.XXX.',
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pixel One',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const MyHomePage(title: 'Pixel 1'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
      ),
      // Expanded використовується для того, щоб малюнок займав усю
      // доступну ширину екрана, а самі пікселі залишалися фіксованими 50x50.
      body: Row(
        children: [
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [for (final row in _digitOne) _buildRow(row)],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String pattern) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [for (final cell in pattern.split('')) _buildCell(cell)],
    );
  }

  Widget _buildCell(String cell) {
    if (cell == 'X') {
      return _buildDot();
    }
    return const SizedBox(width: _pixelSize, height: _pixelSize);
  }

  Widget _buildDot() {
    return Container(
      width: _pixelSize,
      height: _pixelSize,
      decoration: BoxDecoration(
        color: _bgColor,
        borderRadius: const BorderRadius.all(Radius.circular(_borderRadius)),
        border: Border.all(color: _borderColor, width: _borderWidth),
      ),
    );
  }
}
