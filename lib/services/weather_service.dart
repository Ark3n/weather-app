import 'dart:convert';

import 'package:weatherapp/models/forecast_model.dart';
import 'package:weatherapp/models/weather_model.dart';
import 'package:http/http.dart' as http;

class WeatherService {
  static const String _apiKey = 'a65ca8c5430c9c149b23e1bea6f9037a';

  // fetch weather for today
  Future<WeatherModel> fetchWeather(String city) async {
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$_apiKey&units=metric&lang=ru',
    );

    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return WeatherModel.fromJson(data);
    }
    throw Exception('City not found');
  }

  // Forecast for 3 days
  Future<List<ForecastModel>> fetchForecast(String city) async {
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/forecast?q=$city&appid=$_apiKey&units=metric',
    );
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List list = data['list'];
      List<ForecastModel> dailyForecast = [];
      for (var item in list) {
        if (item['dt_txt'].toString().contains('12:00:00')) {
          dailyForecast.add(ForecastModel.fromJson(item));
        }
      }
      return dailyForecast.take(5).toList();
    }
    throw Exception('Error');
  }
}
