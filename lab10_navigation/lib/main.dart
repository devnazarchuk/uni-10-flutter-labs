import 'package:flutter/material.dart';

import 'screens/preview_screen.dart';
import 'screens/text_input_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Text Preview',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      initialRoute: TextInputScreen.route,
      onGenerateRoute: (settings) {
        if (settings.name == PreviewScreen.route) {
          final arguments = settings.arguments;
          final previewArguments = arguments is PreviewArguments
              ? arguments
              : const PreviewArguments(text: 'Hello, Flutter!', fontSize: 44);
          return MaterialPageRoute<String>(
            settings: settings,
            builder: (_) => PreviewScreen(arguments: previewArguments),
          );
        }
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const TextInputScreen(),
        );
      },
    );
  }
}
