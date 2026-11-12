import 'package:flutter/material.dart';

import '../screens/preview_screen.dart';

class TextInputScreen extends StatefulWidget {
  const TextInputScreen({super.key});

  static const route = '/';

  @override
  State<TextInputScreen> createState() => _TextInputScreenState();
}

class _TextInputScreenState extends State<TextInputScreen> {
  final _textController = TextEditingController();
  double _fontSize = 32;
  String? _errorText;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  Future<void> _openPreview() async {
    final text = _textController.text.trim();
    if (text.isEmpty) {
      setState(() => _errorText = 'Please enter some text');
      return;
    }
    setState(() => _errorText = null);

    final result = await Navigator.pushNamed(
      context,
      PreviewScreen.route,
      arguments: PreviewArguments(text: text, fontSize: _fontSize),
    );

    if (!mounted) return;

    if (result == null) {
      _showMessage("Don't know what to say");
    } else if (result == PreviewScreen.okResult) {
      _showMessage('Cool!');
    } else if (result == PreviewScreen.cancelResult) {
      _showMessage("Let's try something else");
    }
  }

  void _showMessage(String message) {
    showDialog<void>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Message'),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.colorScheme.inversePrimary,
        title: const Text('Text preview'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Image.asset(
                      'assets/robot.png',
                      height: 140,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Type something and choose its size',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _textController,
                    maxLines: 3,
                    minLines: 1,
                    onChanged: (_) {
                      if (_errorText != null) {
                        setState(() => _errorText = null);
                      }
                    },
                    decoration: InputDecoration(
                      labelText: 'Text',
                      hintText: 'Enter text to preview',
                      errorText: _errorText,
                      border: const OutlineInputBorder(),
                      prefixIcon: const Icon(Icons.text_fields),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Text('Font size', style: theme.textTheme.titleMedium),
                      const Spacer(),
                      Text(
                        '${_fontSize.round()} px',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: _fontSize,
                    min: 8,
                    max: 96,
                    divisions: 88,
                    label: '${_fontSize.round()} px',
                    onChanged: (value) => setState(() => _fontSize = value),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: _openPreview,
                    icon: const Icon(Icons.visibility_outlined),
                    label: const Text('Preview'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
