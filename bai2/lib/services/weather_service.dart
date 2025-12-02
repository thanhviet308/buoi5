import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  static const String apiKey = 'c097bd31fd4decd9f5ad60e4660764e2';
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  Future<WeatherModel> getWeather(String cityName) async {
    final url = Uri.parse('$baseUrl?q=$cityName&appid=$apiKey&units=metric&lang=vi');
    
    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        return WeatherModel.fromJson(jsonData, cityName);
      } else if (response.statusCode == 404) {
        throw Exception('Không tìm thấy thành phố "$cityName". Vui lòng kiểm tra lại tên thành phố.');
      } else {
        throw Exception('Lỗi khi tải dữ liệu thời tiết. Mã lỗi: ${response.statusCode}');
      }
    } catch (e) {
      if (e.toString().contains('SocketException') || 
          e.toString().contains('Failed host lookup')) {
        throw Exception('Lỗi kết nối mạng. Vui lòng kiểm tra kết nối internet của bạn.');
      }
      rethrow;
    }
  }
}

