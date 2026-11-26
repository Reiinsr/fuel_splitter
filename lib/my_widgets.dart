import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final Function(String) f;
  final String label;
  final String hint;
  final double width;
  const MyTextField({required this.label, required this.hint, required this.f,
      this.width = 160, super.key,});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 13, color: Colors.deepPurple)),
        const SizedBox(height: 4),
        SizedBox(width: width, height: 50,
          child: TextField(
            style: const TextStyle(fontSize: 16),
            decoration: InputDecoration(
                border: const OutlineInputBorder(), hintText: hint, hintStyle: const TextStyle(color: Colors.grey),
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
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.white)),
        Text(value, style: const TextStyle(fontSize: 16, color: Colors.white)),
      ],
    );
  }
}
