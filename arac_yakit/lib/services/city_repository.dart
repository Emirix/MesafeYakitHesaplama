import '../models/city.dart';

class CityRepository {
  // All 81 Turkish provinces
  // Data source: Turkish Statistical Institute (TÜİK)
  // Last updated: 2026-01-06
  static const List<City> _cities = [
    City(code: '01', name: 'Adana'),
    City(code: '02', name: 'Adıyaman'),
    City(code: '03', name: 'Afyonkarahisar'),
    City(code: '04', name: 'Ağrı'),
    City(code: '05', name: 'Amasya'),
    City(code: '06', name: 'Ankara'),
    City(code: '07', name: 'Antalya'),
    City(code: '08', name: 'Artvin'),
    City(code: '09', name: 'Aydın'),
    City(code: '10', name: 'Balıkesir'),
    City(code: '11', name: 'Bilecik'),
    City(code: '12', name: 'Bingöl'),
    City(code: '13', name: 'Bitlis'),
    City(code: '14', name: 'Bolu'),
    City(code: '15', name: 'Burdur'),
    City(code: '16', name: 'Bursa'),
    City(code: '17', name: 'Çanakkale'),
    City(code: '18', name: 'Çankırı'),
    City(code: '19', name: 'Çorum'),
    City(code: '20', name: 'Denizli'),
    City(code: '21', name: 'Diyarbakır'),
    City(code: '22', name: 'Edirne'),
    City(code: '23', name: 'Elazığ'),
    City(code: '24', name: 'Erzincan'),
    City(code: '25', name: 'Erzurum'),
    City(code: '26', name: 'Eskişehir'),
    City(code: '27', name: 'Gaziantep'),
    City(code: '28', name: 'Giresun'),
    City(code: '29', name: 'Gümüşhane'),
    City(code: '30', name: 'Hakkari'),
    City(code: '31', name: 'Hatay'),
    City(code: '32', name: 'Isparta'),
    City(code: '33', name: 'Mersin'),
    City(code: '34', name: 'İstanbul'),
    City(code: '35', name: 'İzmir'),
    City(code: '36', name: 'Kars'),
    City(code: '37', name: 'Kastamonu'),
    City(code: '38', name: 'Kayseri'),
    City(code: '39', name: 'Kırklareli'),
    City(code: '40', name: 'Kırşehir'),
    City(code: '41', name: 'Kocaeli'),
    City(code: '42', name: 'Konya'),
    City(code: '43', name: 'Kütahya'),
    City(code: '44', name: 'Malatya'),
    City(code: '45', name: 'Manisa'),
    City(code: '46', name: 'Kahramanmaraş'),
    City(code: '47', name: 'Mardin'),
    City(code: '48', name: 'Muğla'),
    City(code: '49', name: 'Muş'),
    City(code: '50', name: 'Nevşehir'),
    City(code: '51', name: 'Niğde'),
    City(code: '52', name: 'Ordu'),
    City(code: '53', name: 'Rize'),
    City(code: '54', name: 'Sakarya'),
    City(code: '55', name: 'Samsun'),
    City(code: '56', name: 'Siirt'),
    City(code: '57', name: 'Sinop'),
    City(code: '58', name: 'Sivas'),
    City(code: '59', name: 'Tekirdağ'),
    City(code: '60', name: 'Tokat'),
    City(code: '61', name: 'Trabzon'),
    City(code: '62', name: 'Tunceli'),
    City(code: '63', name: 'Şanlıurfa'),
    City(code: '64', name: 'Uşak'),
    City(code: '65', name: 'Van'),
    City(code: '66', name: 'Yozgat'),
    City(code: '67', name: 'Zonguldak'),
    City(code: '68', name: 'Aksaray'),
    City(code: '69', name: 'Bayburt'),
    City(code: '70', name: 'Karaman'),
    City(code: '71', name: 'Kırıkkale'),
    City(code: '72', name: 'Batman'),
    City(code: '73', name: 'Şırnak'),
    City(code: '74', name: 'Bartın'),
    City(code: '75', name: 'Ardahan'),
    City(code: '76', name: 'Iğdır'),
    City(code: '77', name: 'Yalova'),
    City(code: '78', name: 'Karabük'),
    City(code: '79', name: 'Kilis'),
    City(code: '80', name: 'Osmaniye'),
    City(code: '81', name: 'Düzce'),
  ];

  /// Returns all cities sorted alphabetically by name
  List<City> getAllCities() {
    final sortedCities = List<City>.from(_cities);
    sortedCities.sort((a, b) => a.name.compareTo(b.name));
    return sortedCities;
  }

  /// Finds a city by its province code
  City? getCityByCode(String code) {
    try {
      return _cities.firstWhere((city) => city.code == code);
    } catch (e) {
      return null;
    }
  }

  /// Finds a city by its name (case-insensitive)
  City? getCityByName(String name) {
    try {
      return _cities.firstWhere(
        (city) => city.name.toLowerCase() == name.toLowerCase(),
      );
    } catch (e) {
      return null;
    }
  }
}
