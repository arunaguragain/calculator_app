import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final _controller = TextEditingController();
  double first = 0;
  double second = 0;
  String operator = '';

  final List<String> characters = [
    "C", 
    "*", 
    "/", 
    "<-", 
    "1", 
    "2", 
    "3", 
    "+",
    "4", 
    "5", 
    "6", 
    "-", 
    "7", 
    "8", 
    "9", 
    "*",
    "%", 
    "0", 
    ".", 
    "=",
  ];

  _onButtonPressed(String char) {
    setState(() {
      if (char == "C") {
        _controller.clear();
      } else if (char == "+" || char == "-" || char == "*" || char == "/") {
        first = double.parse(_controller.text);
        operator = char;
        _controller.clear();
      } else if (char == "=") {
        second = double.parse(_controller.text);
        double result = 0;
        switch (operator) {
          case "+":
            result = first + second;
            break;
          case "-":
            result = first - second;
            break;
          case "*":
            result = first * second;
            break;
          case "/":
            result = first / second;
            break;
        }
        _controller.text = result.toString();
      } else {
        _controller.text += char;
      }
    });
  }

  final _globalKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Calculator App',
          style: TextStyle(
            fontWeight: FontWeight.w300,
            letterSpacing: 2,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: _globalKey,
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.black, 
                ),
                alignment: Alignment.centerRight,
                child: Text(
                  _controller.text.isEmpty ? '0' : _controller.text,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    fontSize: 56,
                    fontWeight: FontWeight.w300,
                    color: Colors.white,
                    letterSpacing: 2,
                  ),
                ),
              ),
              SizedBox(height: 20),
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 4,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: [
                  for (var char in characters)
                    ElevatedButton(
                      onPressed: () => _onButtonPressed(char),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ), 
                        backgroundColor: Colors.blueAccent,
                      ),
                      child: Text(
                        char,
                        style: const TextStyle(
                          fontSize: 32, 
                          color: Colors.white),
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
