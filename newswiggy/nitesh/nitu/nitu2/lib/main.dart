import 'package:flutter/material.dart';

void main() {
  runApp(const UnitConverterApp());
}

class UnitConverterApp extends StatelessWidget {
  const UnitConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple Unit Converter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const ConverterScreen(),
    );
  }
}

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  String selectedCategory = 'Length';
  String selectedType = 'Meter to Kilometer';
  final TextEditingController _controller = TextEditingController();
  String _result = '';
  double _inputValue = 0.0;

  final Map<String, List<String>> categories = {
    'Length': [
      'Meter to Kilometer',
      'Kilometer to Meter',
      'Meter to Centimeter',
      'Centimeter to Meter',
    ],
    'Weight': [
      'Kilogram to Gram',
      'Gram to Kilogram',
    ],
    'Temperature': [
      'Celsius to Fahrenheit',
      'Fahrenheit to Celsius',
    ],
  };

  final Map<String, double Function(double)> conversions = {
    'Meter to Kilometer': (v) => v / 1000,
    'Kilometer to Meter': (v) => v * 1000,
    'Meter to Centimeter': (v) => v * 100,
    'Centimeter to Meter': (v) => v / 100,
    'Kilogram to Gram': (v) => v * 1000,
    'Gram to Kilogram': (v) => v / 1000,
    'Celsius to Fahrenheit': (v) => (v * 9 / 5) + 32,
    'Fahrenheit to Celsius': (v) => (v - 32) * 5 / 9,
  };

  void _convert() {
    setState(() {
      try {
        _inputValue = double.parse(_controller.text);
        final func = conversions[selectedType]!;
_result = func(_inputValue).toStringAsFixed(4);
      } catch (e) {
        _result = 'Invalid input';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Unit Converter'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DropdownButton<String>(
              value: selectedCategory,
              onChanged: (value) {
                setState(() {
                  selectedCategory = value!;
                  selectedType = categories[value]![0];
                });
              },
              items: categories.keys.map((cat) => DropdownMenuItem(
                value: cat,
                child: Text(cat),
              )).toList(),
            ),
            const SizedBox(height: 20),
            DropdownButton<String>(
              value: selectedType,
              onChanged: (value) {
                setState(() {
                  selectedType = value!;
                });
              },
              items: categories[selectedCategory]!.map((type) => DropdownMenuItem(
                value: type,
                child: Text(type),
              )).toList(),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Enter value',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _convert,
              child: const Text('Convert'),
            ),
            const SizedBox(height: 20),
            Text(
              _result.isEmpty ? '' : 'Result: $_result',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
