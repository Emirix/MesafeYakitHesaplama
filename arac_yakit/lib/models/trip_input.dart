import 'city.dart';

class TripInput {
  final City origin;
  final City destination;
  final double fuelConsumption; // L/100km
  final double fuelPrice; // TL per liter

  const TripInput({
    required this.origin,
    required this.destination,
    required this.fuelConsumption,
    required this.fuelPrice,
  });
}
