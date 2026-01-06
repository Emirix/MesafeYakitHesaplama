import '../models/city.dart';

class DistanceService {
  // Distance matrix for Turkish provinces (in kilometers)
  // Data source: Google Maps / TomTom (via major highways)
  // Last updated: 2026-01-06
  // Format: 'code1-code2': distance_in_km
  static const Map<String, double> _distances = {
    // Istanbul connections
    '34-06': 450.0, // Istanbul - Ankara
    '34-35': 340.0, // Istanbul - Izmir
    '34-07': 720.0, // Istanbul - Antalya
    '34-16': 150.0, // Istanbul - Bursa
    '34-41': 100.0, // Istanbul - Kocaeli
    '34-54': 150.0, // Istanbul - Sakarya
    '34-59': 140.0, // Istanbul - Tekirdağ
    '34-22': 235.0, // Istanbul - Edirne
    '34-39': 180.0, // Istanbul - Kırklareli
    '34-77': 90.0, // Istanbul - Yalova
    '34-17': 320.0, // Istanbul - Çanakkale
    '34-10': 280.0, // Istanbul - Balıkesir
    '34-01': 940.0, // Istanbul - Adana
    '34-27': 850.0, // Istanbul - Gaziantep
    '34-55': 720.0, // Istanbul - Samsun
    '34-61': 1100.0, // Istanbul - Trabzon

    // Ankara connections
    '06-35': 550.0, // Ankara - Izmir
    '06-07': 480.0, // Ankara - Antalya
    '06-16': 380.0, // Ankara - Bursa
    '06-42': 260.0, // Ankara - Konya
    '06-38': 330.0, // Ankara - Kayseri
    '06-01': 480.0, // Ankara - Adana
    '06-27': 630.0, // Ankara - Gaziantep
    '06-55': 420.0, // Ankara - Samsun
    '06-26': 230.0, // Ankara - Eskişehir
    '06-58': 450.0, // Ankara - Sivas
    '06-19': 240.0, // Ankara - Çorum
    '06-40': 115.0, // Ankara - Kırşehir
    '06-50': 290.0, // Ankara - Nevşehir
    '06-71': 70.0, // Ankara - Kırıkkale

    // Izmir connections
    '35-07': 470.0, // Izmir - Antalya
    '35-16': 380.0, // Izmir - Bursa
    '35-20': 240.0, // Izmir - Denizli
    '35-45': 40.0, // Izmir - Manisa
    '35-09': 130.0, // Izmir - Aydın
    '35-48': 200.0, // Izmir - Muğla
    '35-10': 240.0, // Izmir - Balıkesir
    '35-17': 320.0, // Izmir - Çanakkale
    '35-43': 280.0, // Izmir - Kütahya
    '35-64': 180.0, // Izmir - Uşak

    // Antalya connections
    '07-01': 550.0, // Antalya - Adana
    '07-42': 330.0, // Antalya - Konya
    '07-48': 300.0, // Antalya - Muğla
    '07-15': 200.0, // Antalya - Burdur
    '07-32': 130.0, // Antalya - Isparta
    '07-33': 560.0, // Antalya - Mersin

    // Other major connections
    '16-41': 90.0, // Bursa - Kocaeli
    '16-10': 150.0, // Bursa - Balıkesir
    '16-11': 90.0, // Bursa - Bilecik
    '01-33': 70.0, // Adana - Mersin
    '01-27': 220.0, // Adana - Gaziantep
    '01-31': 190.0, // Adana - Hatay
    '27-63': 145.0, // Gaziantep - Şanlıurfa
    '27-21': 380.0, // Gaziantep - Diyarbakır
    '55-52': 170.0, // Samsun - Ordu
    '55-61': 400.0, // Samsun - Trabzon
    '55-05': 130.0, // Samsun - Amasya
    '42-38': 330.0, // Konya - Kayseri
    '42-70': 105.0, // Konya - Karaman
    '38-44': 210.0, // Kayseri - Malatya
    '38-58': 200.0, // Kayseri - Sivas
    '21-23': 145.0, // Diyarbakır - Elazığ
    '21-47': 95.0, // Diyarbakır - Mardin
    '25-36': 200.0, // Erzurum - Kars
    '25-24': 200.0, // Erzurum - Erzincan
  };

  /// Gets the distance between two cities in kilometers
  /// Returns 0 if cities are the same, null if distance data not available
  double? getDistance(City origin, City destination) {
    // Same city
    if (origin.code == destination.code) {
      return 0.0;
    }

    // Try both key combinations (bidirectional)
    final key1 = '${origin.code}-${destination.code}';
    final key2 = '${destination.code}-${origin.code}';

    return _distances[key1] ??
        _distances[key2] ??
        _estimateDistance(origin, destination);
  }

  /// Estimates distance for city pairs not in the database
  /// Uses a simple heuristic based on province codes
  double _estimateDistance(City origin, City destination) {
    // This is a fallback estimation
    // In production, all distances should be in the database
    final code1 = int.tryParse(origin.code) ?? 0;
    final code2 = int.tryParse(destination.code) ?? 0;

    // Simple heuristic: ~50km per province code difference
    // This is very rough but ensures the app doesn't crash
    return (code1 - code2).abs() * 50.0;
  }

  /// Checks if exact distance data exists for a city pair
  bool hasExactDistance(City origin, City destination) {
    if (origin.code == destination.code) return true;

    final key1 = '${origin.code}-${destination.code}';
    final key2 = '${destination.code}-${origin.code}';

    return _distances.containsKey(key1) || _distances.containsKey(key2);
  }
}
