import 'dart:math';

import 'package:flutter/material.dart';

void main() => runApp(const QuoteApp());

class QuoteApp extends StatelessWidget { 
  const QuoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const QuoteScreen(),
    );
  }
}

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
  // Each quote is [text, author]
  final List<List<String>> quotes = [
    ['Well done is better than well said.', 'Benjamin Franklin'],
    ['A journey of a thousand miles begins with a single step.', 'Lao Tzu'],
    [
      'Nothing great was ever achieved without enthusiasm.',
      'Ralph Waldo Emerson',
    ],
    ['The unexamined life is not worth living.', 'Socrates'],
    ['To thine own self be true.', 'William Shakespeare'],
    ['Knowledge is power.', 'Francis Bacon'],
  ];

  // Random quote when the app opens
  late int index = Random().nextInt(quotes.length);

  void newQuote() {
    setState(() {
      // Skips the current quote, so it always changes
      index = (index + 1 + Random().nextInt(quotes.length - 1)) % quotes.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Random Quote'), centerTitle: true),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Text(
                        '“${quotes[index][0]}”',
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 22),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        '- ${quotes[index][1]}',
                        style: const TextStyle(fontStyle: FontStyle.italic),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              FilledButton(onPressed: newQuote, child: const Text('New Quote')),
            ],
          ),
        ),
      ),
    );
  }
}