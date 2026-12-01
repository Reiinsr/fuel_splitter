import 'package:flutter/material.dart';
import 'my_widgets.dart';

class Page2 extends StatefulWidget {
  const Page2({Key? key}) : super(key: key);

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  final double _rate = 90000; // 1$ = 90000 LL
  double _dollars = -1;
  String _text = '--';

  void updateDollars(String text) {
    if (text.trim() == '') {
      _dollars = -1;
    } else {
      try {
        _dollars = double.parse(text);
      } catch (e) {
        _dollars = -2;
      }
    }
  }

  void convert() {
    setState(() {
      if (_dollars == -1) {
        _text = 'Please enter an amount';
      } else if (_dollars == -2) {
        _text = 'Use numbers only';
      } else if (_dollars < 0) {
        _text = 'Amount must be 0 or more';
      } else {
        _text = '${(_dollars * _rate).toStringAsFixed(0)} LL';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Dollar to LBP'),
          centerTitle: true,
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text('1\$ = 90000 LL', style: TextStyle(fontSize: 18, color: Colors.deepPurple)),
              const SizedBox(height: 20),
              MyTextField(label: 'Amount in dollars', hint: 'e.g 25', f: updateDollars),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: () {convert();},
                  child: const Text('CONVERT', style: TextStyle(fontSize: 24))),
              const SizedBox(height: 20),
              Text(_text, style: const TextStyle(fontSize: 28, color: Colors.deepPurple)),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: () {
                Navigator.of(context).pop();
              },
                  child: const Icon(Icons.navigate_before, size: 50)),
            ],
          ),
        )
    );
  }
}
