import 'package:flutter/material.dart';

class PreviewArguments {
  const PreviewArguments({required this.text, required this.fontSize});

  final String text;
  final double fontSize;
}

class PreviewScreen extends StatelessWidget {
  const PreviewScreen({super.key, required this.arguments});

  static const route = '/preview';
  static const okResult = 'ok';
  static const cancelResult = 'cancel';

  final PreviewArguments arguments;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.colorScheme.inversePrimary,
        title: const Text('Preview'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    child: Text(
                      arguments.text,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: arguments.fontSize),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context, cancelResult);
                      },
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context, okResult);
                      },
                      child: const Text('Ok'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
