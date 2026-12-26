import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/providers/weather_provider.dart';
import 'package:weather_app/screens/city_screen.dart';
import 'package:weather_app/widgets/city_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<WeatherProvider>();
    Widget body;
    if (p.loading && p.cities.isEmpty) {
      body = const Center(child: CircularProgressIndicator());
    } else if (p.error != null && p.cities.isEmpty) {
      body = Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off, size: 52),
              const SizedBox(height: 10),
              Text(p.error!, textAlign: TextAlign.center),
              const SizedBox(height: 10),
              OutlinedButton(onPressed: p.load, child: const Text('Try again')),
            ],
          ),
        ),
      );
    } else if (p.cities.isEmpty) {
      body = const Center(child: Text('No cities yet'));
    } else {
      body = RefreshIndicator(
        onRefresh: p.load,
        child: ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          itemCount: p.cities.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (_, i) => CityCard(
            city: p.cities[i],
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CityScreen(id: p.cities[i].id, name: p.cities[i].name))),
          ),
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Weather Stations', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('Live readings from our ESP32 stations', style: TextStyle(fontSize: 12, color: Colors.black54)),
          ],
        ),
        actions: [IconButton(tooltip: 'Refresh', onPressed: p.load, icon: const Icon(Icons.refresh))],
      ),
      body: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 640), child: body)),
    );
  }
}
