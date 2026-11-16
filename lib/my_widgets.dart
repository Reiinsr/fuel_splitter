import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final Function(String) f;
  final String label;
  final String hint;
  final double width;
  const MyTextField({required this.label, required this.hint, required this.f,
      this.width = 160.0, super.key,});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 13.0, color: Colors.deepPurple)),
        const SizedBox(height: 4.0),
        SizedBox(width: width, height: 50.0,
          child: TextField(
            style: const TextStyle(fontSize: 16.0),
            decoration: InputDecoration(
                border: const OutlineInputBorder(), hintText: hint
            ),
            onChanged: (text) { f(text);},
          ),
        ),
      ],
    );
  }
}

class ResultBox extends StatelessWidget {
  final String label;
  final String value;
  const ResultBox({required this.label, required this.value, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 12.0, color: Colors.white)),
        Text(value, style: const TextStyle(fontSize: 16.0, color: Colors.white)),
      ],
    );
  }
}
