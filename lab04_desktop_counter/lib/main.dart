import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Desktop Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // 1. Змінено seedColor з deepPurple на teal.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      // 2. Змінено заголовок головного екрана.
      home: const MyHomePage(title: "КН-31з: Artem's desktop app"),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // 3. Змінено крок лічильника з 1 на 2.
      _counter += 2;
      // 4. Додано вивід у консоль після кожного натискання.
      debugPrint('Counter value: $_counter');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // 5. Заголовок AppBar вирівняно по центру.
        centerTitle: true,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // 6. Додано іконку над текстом.
            Icon(
              Icons.desktop_windows,
              size: 64,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 16),
            // 7. Додано вітальний текст.
            const Text(
              'Welcome to Flutter Desktop!',
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 24),
            const Text('You have pushed the button this many times:'),
            // 8. Змінено стиль числа та його колір.
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            // 9. Додано відступ знизу під основним вмістом.
            const SizedBox(height: 48),
          ],
        ),
      ),
      // 10. Змінено іконку та підказку FloatingActionButton.
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _incrementCounter,
        tooltip: 'Add two',
        icon: const Icon(Icons.thumb_up_alt),
        label: const Text('Add'),
      ),
    );
  }
}
