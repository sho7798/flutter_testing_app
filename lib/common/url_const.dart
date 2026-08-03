// https://geocoding-api.open-meteo.com/v1/search?name=Yan&count=10
// https://api.open-meteo.com/v1/forecast?latitude=43.0389&longitude=-87.90647&current_weather=true

// Color(0xff3949AB),
// Color(0xff283593)
// ]

// Weather status codes
// extension on num {
// String toCondition() {
// switch (this) {
// case 0:
// return 'Clear';
// case 1:
// case 2:
// case 3:
// case 45:
// case 48:
// return 'Cloud';
// case 51:
// case 53:
// case 55:
// case 56:
// case 57:
// case 61:
// case 63:
// case 65:
// case 66:
// case 67:
// case 80:
// case 81:
// case 82:
// case 95:
// case 96:
// case 99:
// return 'Rainy';
// case 71:
// case 73:
// case 75:
// case 77:
// case 85:
// case 86:
// return 'Snowy';
// default:
// return 'Unknown';
// }
// }
// }

// extension on String {
// String toEmoji() {
// switch (this) {
// case "Clear":
// return '☀️';
// case "Rainy":
// return '🌧️';
// case 'Cloud':
// return '☁️';
// case 'Snowy':
// return '🌨️';
// default:
// return 'Unknown';
// }
// }
// }

class UrlConst {
  static const String searchBaseUrl =
      'https://geocoding-api.open-meteo.com/v1/';
  static const String weatherBaseUrl = 'https://api.open-meteo.com/v1/';
  static const String citySearch = 'search';

  static const String weatherDetailBaseUrl = 'https://api.open-meteo.com/v1/';
  static const String forecast = 'forecast';
}
