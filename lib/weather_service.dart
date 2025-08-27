import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weather_app/weather_model.dart';

class WeatherService {
  final String _apiKey = 'ef714311dfe441b79e7214854252102';

  Future<WeatherModel> fetchWeather(String city) async {
    final url = Uri.parse(
      'http://api.weatherapi.com/v1/current.json?key=$_apiKey&q=$city',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return WeatherModel.fromJson(data);
    } else {
      throw Exception('Erro ao buscar clima');
    }
  }
}