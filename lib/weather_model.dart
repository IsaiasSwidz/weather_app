class WeatherModel {
  final String text;
  final String name;
  final double temperature;
  final double sensacaoTermica;
  final double velocVento;
  final String icon;

  WeatherModel({required this.text, required this.name, required this.temperature, 
    required this.sensacaoTermica, required this.velocVento, required this.icon});

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      text: json['current']['condition']['text'],
      name: json['location']['name'],
      icon: json['current']['condition']['icon'],
      temperature: json['current']['temp_c'].toDouble(),
      sensacaoTermica: json['current']['feelslike_c'].toDouble(),
      velocVento: json['current']['wind_kph'].toDouble(),
    );
  }
}