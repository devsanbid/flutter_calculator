import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  static const List<String> _buttons = [
    'C',
    '*',
    '/',
    '<-',
    '1',
    '2',
    '3',
    '+',
    '4',
    '5',
    '6',
    '-',
    '7',
    '8',
    '9',
    '%', 
    '0',
    '.',
    '=',
  ];

  String _display = '0';
  double? _num1;
  String? _operator;
  bool _shouldResetDisplay = false;

  void _onButtonPressed(String label) {
    setState(() {
      if (label == 'C') {
        _clearAll();
      } else if (label == '<-') {
        _backspace();
      } else if (label == '+' || label == '-' || label == '*' || label == '/' || label == '%') {
        _selectOperator(label);
      } else if (label == '=') {
        _calculateResult();
      } else {
        _inputNumberOrDecimal(label);
      }
    });
  }

  void _clearAll() {
    _display = '0';
    _num1 = null;
    _operator = null;
    _shouldResetDisplay = false;
  }

  void _backspace() {
    if (_display.length > 1) {
      _display = _display.substring(0, _display.length - 1);
    } else {
      _display = '0';
    }
  }

  void _selectOperator(String label) {
    _num1 = double.tryParse(_display);
    _operator = label;
    _shouldResetDisplay = true;
  }

  void _inputNumberOrDecimal(String label) {
    if (label == '.' && _display.contains('.')) return;

    if (_display == '0' && label != '.' || _shouldResetDisplay) {
      _display = label;
      _shouldResetDisplay = false;
    } else {
      _display += label;
    }
  }

  void _calculateResult() {
    if (_num1 == null || _operator == null) return;

    double num2 = double.tryParse(_display) ?? 0;
    double finalResult = 0;

    switch (_operator) {
      case '+':
        finalResult = _num1! + num2;
        break;
      case '-':
        finalResult = _num1! - num2;
        break;
      case '*':
        finalResult = _num1! * num2;
        break;
      case '/':
        if (num2 == 0) {
          _display = 'Error';
          _num1 = null;
          _operator = null;
          return;
        }
        finalResult = _num1! / num2;
        break;
      case '%':
        finalResult = _num1! % num2;
        break;
    }

    if (finalResult % 1 == 0) {
      _display = finalResult.toInt().toString();
    } else {
      _display = finalResult.toString();
    }

    _num1 = null;
    _operator = null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator App'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        leading: const BackButton(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 80,
              padding: const EdgeInsets.all(12),
              alignment: Alignment.centerRight,
              decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
              child: Text(
                _display,
                style: const TextStyle(fontSize: 32, color: Colors.black, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: GridView.count(
                crossAxisCount: 4,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.0, 
                children: [
                  for (final label in _buttons)
                    ElevatedButton(
                      onPressed: () => _onButtonPressed(label),
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      child: Text(label, style: const TextStyle(fontSize: 18)),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
