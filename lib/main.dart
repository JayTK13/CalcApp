import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String displayText = "0";

  // Variables used for calculation
  double firstnumop = 0;
  double secondnumop = 0;
  String operator = "";

  // Handle number button presses
  void onNumberPressed(String number) {
    setState(() {
      if (displayText == "0" ||
          displayText == "Error" ||
          displayText == "Cannot divide by 0") {
        displayText = number;
      } else {
        displayText += number;
      }
    });
  }

  // Handle operator button presses
  void onOperatorPressed(String op) {
    setState(() {
      firstnumop = double.tryParse(displayText) ?? 0;
      operator = op;
      displayText = "0";
    });
  }

  // Result calculation with error handling
  void calculateResult() {
    setState(() {
      // If no operator was selected
      if (operator == "") {
        displayText = "Error";
        return;
      }

      secondnumop = double.tryParse(displayText) ?? 0;

      // Division by zero check
      if (operator == "/" && secondnumop == 0) {
        displayText = "Cannot divide by 0";
        operator = "";
        return;
      }

      double result = 0;

      if (operator == "+") {
        result = firstnumop + secondnumop;
      } else if (operator == "-") {
        result = firstnumop - secondnumop;
      } else if (operator == "*") {
        result = firstnumop * secondnumop;
      } else if (operator == "/") {
        result = firstnumop / secondnumop;
      }

      displayText = result.toString();

      // Resets operator after calculation of equation
      operator = "";
    });
  }

  // Reset calculator to initial state
  void clearAll() {
    setState(() {
      displayText = "0";
      firstnumop = 0;
      secondnumop = 0;
      operator = "";
    });
  }

  // Positive and negative handler
  void toggleSign() {
    setState(() {
      // Cease operation if showing error
      if (displayText == "Error" || displayText == "Cannot divide by 0") {
        return;
      }

      double currentNumber = double.tryParse(displayText) ?? 0;

      if (currentNumber == 0) {
        displayText = "0";
        return;
      }

      currentNumber = currentNumber * -1;

      displayText = currentNumber.toString();
    });
  }

  //button builder
  Widget buildButton(String text, {Color color = Colors.blue}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: const EdgeInsets.all(20),
          ),
          onPressed: () {
            if (text == "AC") {
              clearAll();
            } else if (text == "+/-") {
              toggleSign();
            } else if (text == "=") {
              calculateResult();
            } else if (text == "+" ||
                text == "-" ||
                text == "*" ||
                text == "/") {
              onOperatorPressed(text);
            } else {
              onNumberPressed(text);
            }
          },
          child: Text(text, style: const TextStyle(fontSize: 24)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Simple Calculator App"),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          // Creates display area
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.all(20),
            child: Text(displayText, style: const TextStyle(fontSize: 40)),
          ),

          // Layout of buttons
          Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    buildButton("7"),
                    buildButton("8"),
                    buildButton("9"),
                    buildButton("/", color: Colors.yellow),
                  ],
                ),
                Row(
                  children: [
                    buildButton("4"),
                    buildButton("5"),
                    buildButton("6"),
                    buildButton("*", color: Colors.yellow),
                  ],
                ),
                Row(
                  children: [
                    buildButton("1"),
                    buildButton("2"),
                    buildButton("3"),
                    buildButton("-", color: Colors.yellow),
                  ],
                ),
                Row(
                  children: [
                    buildButton("AC", color: Colors.purple),
                    buildButton("+/-", color: Colors.grey),
                    buildButton("0"),
                    buildButton("+", color: Colors.yellow),
                  ],
                ),
                Row(children: [buildButton("=", color: Colors.green)]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
