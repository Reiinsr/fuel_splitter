import 'package:flutter/material.dart';
import 'trip.dart';
import 'my_widgets.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  double _distance = -1, _consumption = -1, _fuelPrice = -1, _people = -1;
  double _parking = 0;

  bool _roundTrip = false;
  Color _oneWayColor = Colors.deepPurple;
  Color _roundTripColor = Colors.grey;

  String _perPerson = '--';
  String _liters = '--', _total = '--';
  String _message = 'Fill in the trip details';
  String image = 'assets/start.png';

  double readNumber(String text, [double emptyValue = -1]) {
    if (text.trim() == '') {
      return emptyValue;
    }
    try {
      return double.parse(text);
    } catch (e) {
      return -2;
    }
  }

  void updateDistance(String text) { _distance = readNumber(text); }
  void updateConsumption(String text) { _consumption = readNumber(text); }
  void updateFuelPrice(String text) { _fuelPrice = readNumber(text); }
  void updatePeople(String text) { _people = readNumber(text); }
  void updateParking(String text) { _parking = readNumber(text, 0); }

  void setTripType(bool roundTrip) {
    setState(() {
      _roundTrip = roundTrip;
      if (roundTrip) {
        _oneWayColor = Colors.grey;
        _roundTripColor = Colors.deepPurple;
      } else {
        _oneWayColor = Colors.deepPurple;
        _roundTripColor = Colors.grey;
      }
    });
  }

  String chooseImage(double km) {
    if (km <= 50) {
      return 'assets/city.png';
    } else if (km <= 300) {
      return 'assets/highway.png';
    }
    return 'assets/long.png';
  }

  void clearResults(String message) {
    _perPerson = '--';
    _liters = '--';
    _total = '--';
    _message = message;
    image = 'assets/start.png';
  }

  void calculate() {
    setState(() {
      if (_distance == -1 || _consumption == -1 || _fuelPrice == -1 || _people == -1) {
        clearResults('Please fill all fields');
      } else {
        try {
          Trip trip = Trip(distance: _distance, consumption: _consumption,
              fuelPrice: _fuelPrice, people: _people,
              parking: _parking, roundTrip: _roundTrip);
          _perPerson = show(trip.costPerPerson);
          _liters = '${show(trip.liters)} L';
          _total = show(trip.totalCost);
          String people = 'people';
          if (trip.people == 1) {
            people = 'person';
          }
          _message = '${show(trip.totalDistance)} km in total, split between ${show(trip.people)} $people';
          image = chooseImage(trip.totalDistance);
        } catch (e) {
          clearResults('$e');
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          title: const Text('Trip Fuel Splitter'),
          centerTitle: true,
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Column(
            children: [
              const SizedBox(height: 12.0),
              SizedBox(width: 340.0,
                child: Container(
                  color: Colors.deepPurple,
                  child: Column(
                    children: [
                      const SizedBox(height: 8.0),
                      const Text('Each person pays', style: TextStyle(fontSize: 16.0, color: Colors.white)),
                      Text(_perPerson, style: const TextStyle(fontSize: 36.0, color: Colors.white)),
                      const SizedBox(height: 6.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ResultBox(label: 'Fuel', value: _liters),
                          ResultBox(label: 'Total cost', value: _total),
                        ],
                      ),
                      const SizedBox(height: 6.0),
                      Text(_message, style: const TextStyle(fontSize: 13.0, color: Colors.white)),
                      const SizedBox(height: 8.0),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  MyTextField(label: 'One-way distance (km)', hint: 'e.g. 120', f: updateDistance),
                  MyTextField(label: 'Liters per 100 km', hint: 'e.g. 8', f: updateConsumption),
                ],
              ),
              const SizedBox(height: 8.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  MyTextField(label: 'Fuel price per liter', hint: 'e.g. 1.2', f: updateFuelPrice),
                  MyTextField(label: 'Number of people', hint: 'e.g. 4', f: updatePeople),
                ],
              ),
              const SizedBox(height: 8.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  MyTextField(label: 'Parking', hint: 'optional', f: updateParking),
                ],
              ),
              const SizedBox(height: 12.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(onPressed: () {setTripType(false);},
                      child: Text('One way', style: TextStyle(fontSize: 18.0, color: _oneWayColor))),
                  ElevatedButton(onPressed: () {setTripType(true);},
                      child: Text('Round trip', style: TextStyle(fontSize: 18.0, color: _roundTripColor))),
                ],
              ),
              const SizedBox(height: 10.0),
              ElevatedButton(onPressed: () {calculate();},
                  child: const Text('CALCULATE', style: TextStyle(fontSize: 24.0))),
              const SizedBox(height: 12.0),
              Image.asset(image, width: 250.0, height: 110.0),
            ],
          ),
        )
    );
  }
}
