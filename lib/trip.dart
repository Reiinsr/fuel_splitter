double round2(double x) => (x * 100 + 0.5) ~/ 1 / 100;

String show(double x) {
  if (x % 1 == 0) {
    return '${x ~/ 1}';
  }
  return '$x';
}

class TripException {
  String message;
  TripException(this.message);

  @override
  String toString() {
    return message;
  }
}

class Trip {
  double _distance = 0;
  double _consumption = 0;
  double _fuelPrice = 0;
  double _people = 1;
  double _parking = 0;
  bool roundTrip = false;

  Trip({required double distance, required double consumption,
      required double fuelPrice, required double people,
      double parking = 0, this.roundTrip = false}) {
    this.distance = distance;
    this.consumption = consumption;
    this.fuelPrice = fuelPrice;
    this.people = people;
    this.parking = parking;
  }

  double get distance => _distance;
  set distance(double d) {
    if (d > 0 && d <= 5000) {
      _distance = d;
    } else {
      throw TripException('Distance must be more than 0 and up to 5000 km');
    }
  }

  double get consumption => _consumption;
  set consumption(double c) {
    if (c > 0 && c <= 50) {
      _consumption = c;
    } else {
      throw TripException('Consumption must be more than 0 and up to 50');
    }
  }

  double get fuelPrice => _fuelPrice;
  set fuelPrice(double p) {
    if (p > 0) {
      _fuelPrice = p;
    } else {
      throw TripException('Fuel price must be more than 0');
    }
  }

  double get people => _people;
  set people(double p) {
    if (p >= 1 && p <= 10 && p % 1 == 0) {
      _people = p;
    } else {
      throw TripException('People must be a whole number from 1 to 10');
    }
  }

  double get parking => _parking;
  set parking(double p) {
    if (p >= 0) {
      _parking = p;
    } else {
      throw TripException('Parking must be a number, 0 or more');
    }
  }

  double get totalDistance {
    if (roundTrip) {
      return _distance * 2;
    }
    return _distance;
  }

  double get liters => round2(totalDistance * _consumption / 100);
  double get fuelCost => round2(totalDistance * _consumption / 100 * _fuelPrice);
  double get totalCost => round2(fuelCost + _parking);
  double get costPerPerson => round2(totalCost / _people);

  @override
  String toString() {
    return 'Distance: $totalDistance km Total: $totalCost Per person: $costPerPerson';
  }
}
