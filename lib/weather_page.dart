import 'package:flutter/material.dart';
import 'package:weather_app/weather_controller.dart';
import 'package:weather_app/weather_service.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final TextEditingController _cityController = TextEditingController();
  final WeatherController _controller = WeatherController(WeatherService());
  final List<Object> _weatherList = [];
  int _indexWeatherList = 0;
  String? _weatherDescription;
  String? _weatherIconUrl;

  Future<void> _getWeather() async {
    final model = await _controller.getWeather(_cityController.text);
    setState(() {
      if (model == null) {
        _weatherDescription = 'Erro ao buscar clima';
        _weatherIconUrl = null;
      } else {
        _weatherDescription =
            'Clima: ${model.text}\nTemperatura: ${model.temperature}°C' +
            '\nSensação Térmica: ${model.sensacaoTermica}°C\nVelocidade do vento: ${model.velocVento}km/h';
        _weatherIconUrl = model.icon;
        _weatherList.add({
          'id': _indexWeatherList,
          'name': model.name,
          'clima': model.text,
          'temperatura': model.temperature,
          'sensacaoTermica': model.sensacaoTermica,
          'velocVento': model.velocVento,
          'icon': model.icon,
        });
        _indexWeatherList++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Consultar Clima')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _cityController,
              decoration: const InputDecoration(
                labelText: 'Digite o nome da cidade',
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _getWeather,
              child: const Text('Buscar Clima'),
            ),
            const SizedBox(height: 32),
            if (_weatherIconUrl != null)
              Image.network(
                _weatherIconUrl!,
                width: 80,
                height: 80,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.cloud, size: 64, color: Colors.grey);
                },
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const CircularProgressIndicator();
                },
              ),
            const SizedBox(height: 16),
            Text(
              _weatherDescription ?? 'Nenhuma informação carregada',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            if (_weatherList.isNotEmpty)
              Expanded(
                child: ListView.builder(
                  itemCount: _weatherList.length,
                  itemBuilder: (context, index) {
                    final weather = _weatherList[index] as Map<String, dynamic>;
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 4,
                      ),
                      elevation: 2,
                      child: ListTile(
                        leading: weather['icon'] != null
                            ? Image.network(
                                weather['icon'],
                                width: 40,
                                height: 40,
                                errorBuilder: (_, _, _) =>
                                    const Icon(Icons.error),
                              )
                            : const Icon(Icons.cloud_off),
                        title: Text(
                          weather['clima'] ?? 'Clima desconhecido',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Região: ${weather['name']}'),
                            Text('Temperatura: ${weather['temperatura']}°C'),
                            Text(
                              'Sens. Térmica: ${weather['sensacaoTermica']}°C',
                            ),
                            Text('Vento: ${weather['velocVento']} km/h'),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}