import 'package:flutter/material.dart';
import 'services/weather_service.dart';

class HomeScreen extends StatefulWidget {
  final double latitude;
  final double longitude;

  const HomeScreen({super.key, required this.latitude, required this.longitude});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final WeatherService _weatherService = WeatherService();
  final TextEditingController _searchController = TextEditingController();

  String city = '';
  double temperature = 0;
  String description = '';
  String iconCode = '';
  bool isLoading = true;
  bool isSearchMode = false;

  @override
  void initState() {
    super.initState();
    fetchWeatherByLocation();
  }

  Future<void> fetchWeatherByLocation() async {
    setState(() => isLoading = true);
    try {
      final data = await _weatherService.getWeatherByLocation(widget.latitude, widget.longitude);
      setState(() {
        city = data['name'];
        temperature = data['main']['temp'];
        description = data['weather'][0]['description'];
        iconCode = data['weather'][0]['icon'];
        isLoading = false;
        isSearchMode = false;
      });
    } catch (e) {
      setState(() {
        description = 'Failed to fetch weather';
        isLoading = false;
      });
    }
  }

  Future<void> fetchWeatherByCity(String cityName) async {
    setState(() => isLoading = true);
    try {
      final data = await _weatherService.getWeatherByCity(cityName);
      setState(() {
        city = data['name'];
        temperature = data['main']['temp'];
        description = data['weather'][0]['description'];
        iconCode = data['weather'][0]['icon'];
        isLoading = false;
        isSearchMode = true;
      });
    } catch (e) {
      setState(() {
        description = 'City not found';
        isLoading = false;
        iconCode = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SkyCast'),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFA1C4FD), Color(0xFF4C7DC0)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // 🔍 Search Bar at Top
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Enter city name',
                filled: true,
                fillColor: Colors.white,
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    final cityName = _searchController.text.trim();
                    if (cityName.isNotEmpty) {
                      fetchWeatherByCity(cityName);
                    }
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 130),

            // 🏙️ City Name
            Center(child: Text(city, style: const TextStyle(fontSize: 28, color: Colors.white))),

            // 🌤️ Weather Icon
            if (iconCode.isNotEmpty)
              Center(
                child: Image.network(
                  "https://openweathermap.org/img/wn/$iconCode@4x.png",
                  width: 100,
                  height: 100,
                ),
              ),

            // 🌡️ Temperature
            Center(
              child: Text(
                "${temperature.toStringAsFixed(1)}°C",
                style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),

            // 🌥️ Description
            Center(
              child: Text(
                description.toUpperCase(),
                style: const TextStyle(fontSize: 20, color: Colors.white70),
              ),
            ),
            const SizedBox(height: 30),

            // 📍 Use Location Button
            Center(
              child: ElevatedButton.icon(
                onPressed: fetchWeatherByLocation,
                icon: const Icon(Icons.my_location),
                label: const Text("Use Current Location"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
