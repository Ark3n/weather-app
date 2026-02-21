import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weatherapp/providers/weather_provider.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    return Scaffold(
      appBar: AppBar(title: Text('Search city')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(hintText: 'Enter city'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await provider.fetchWeather(controller.text);
                if (context.mounted) {
                  if (provider.error == null) {
                    Navigator.pop(context);
                  } else {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text('City not found')));
                  }
                }
              },
              child: provider.isLoading
                  ? CircularProgressIndicator()
                  : Text('Start Search'),
            ),
          ],
        ),
      ),
    );
  }
}
