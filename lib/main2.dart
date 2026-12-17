import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
  // runApp(LifecycleExample());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CounterApp(),
    );
  }
}

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  _CounterAppState createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      if (_counter > 0) _counter--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("State Management: Counter App"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "You have pressed the button this many times:",
              style: TextStyle(fontSize: 18),
            ),
            Text(
              '$_counter',
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _decrementCounter,
                  child: const Text("-"),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: _incrementCounter,
                  child: const Text("+"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// --------------------------
class LifecycleExample extends StatefulWidget {
  const LifecycleExample({super.key});

  @override
  _LifecycleExampleState createState() => _LifecycleExampleState();
}

class _LifecycleExampleState extends State<LifecycleExample> {
  int _counter = 0;

  @override
  void initState() {
    super.initState();
    print("initState called");
  }

  @override
  void dispose() {
    print("dispose called");
    super.dispose();
  }

  void _incrementCounter() {
    setState(() {
      _counter++;
      print("setState called, counter: $_counter");
    });
  }

  @override
  Widget build(BuildContext context) {
    print("build method called");
    return Scaffold(
      appBar: AppBar(
        title: const Text("Widget Lifecycle Example"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Lifecycle Example",
              style: TextStyle(fontSize: 24),
            ),
            Text(
              "Counter: $_counter",
              style: const TextStyle(fontSize: 36),
            ),
            ElevatedButton(
              onPressed: _incrementCounter,
              child: const Text("Increment Counter"),
            ),
          ],
        ),
      ),
    );
  }
}
