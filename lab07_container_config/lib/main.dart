import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Container Configurator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const ContainerConfigScreen(),
    );
  }
}

/// Варіант 2 (номер у журналі 8): конфігурування значень заокруглення кутків
/// контейнера розміром 150x150 синього кольору.
class ContainerConfigScreen extends StatefulWidget {
  const ContainerConfigScreen({super.key});

  @override
  State<ContainerConfigScreen> createState() => _ContainerConfigScreenState();
}

class _ContainerConfigScreenState extends State<ContainerConfigScreen> {
  double _topLeft = 16;
  double _topRight = 48;
  double _bottomLeft = 48;
  double _bottomRight = 16;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.colorScheme.inversePrimary,
        title: const Text('Container configurator'),
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 120),
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(_topLeft),
                        topRight: Radius.circular(_topRight),
                        bottomLeft: Radius.circular(_bottomLeft),
                        bottomRight: Radius.circular(_bottomRight),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('150 × 150', style: theme.textTheme.titleMedium),
                ],
              ),
            ),
          ),
          Card(
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Corner radius', style: theme.textTheme.titleMedium),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            _topLeft = 0;
                            _topRight = 0;
                            _bottomLeft = 0;
                            _bottomRight = 0;
                          });
                        },
                        child: const Text('Reset'),
                      ),
                    ],
                  ),
                  _RadiusSlider(
                    label: 'Top left',
                    value: _topLeft,
                    onChanged: (value) => setState(() => _topLeft = value),
                  ),
                  _RadiusSlider(
                    label: 'Top right',
                    value: _topRight,
                    onChanged: (value) => setState(() => _topRight = value),
                  ),
                  _RadiusSlider(
                    label: 'Bottom left',
                    value: _bottomLeft,
                    onChanged: (value) => setState(() => _bottomLeft = value),
                  ),
                  _RadiusSlider(
                    label: 'Bottom right',
                    value: _bottomRight,
                    onChanged: (value) => setState(() => _bottomRight = value),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RadiusSlider extends StatelessWidget {
  const _RadiusSlider({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final double value;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 96, child: Text(label)),
        Expanded(
          child: Slider(
            value: value,
            min: 0,
            max: 75,
            divisions: 75,
            label: value.round().toString(),
            onChanged: onChanged,
          ),
        ),
        SizedBox(
          width: 36,
          child: Text(value.round().toString(), textAlign: TextAlign.end),
        ),
      ],
    );
  }
}
