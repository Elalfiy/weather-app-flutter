import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/providers/weather_provider.dart';
import 'package:weather_app/services/api.dart';
import 'package:weather_app/services/look.dart';
import 'package:weather_app/widgets/temp_chart.dart';

class CityScreen extends StatefulWidget {
  final int id;
  final String name;

  const CityScreen({super.key, required this.id, required this.name});

  @override
  State<CityScreen> createState() => _CityScreenState();
}

class _CityScreenState extends State<CityScreen> {
  CityDetails? city;
  String? error;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      final c = await context.read<WeatherProvider>().details(widget.id);
      if (mounted) {
        setState(() {
          city = c;
          error = null;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => error = Api.error(e));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = city;
    return Scaffold(
      appBar: AppBar(title: Text(widget.name)),
      body: c == null
          ? Center(child: error == null ? const CircularProgressIndicator() : Text(error!))
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: RefreshIndicator(onRefresh: load, child: _content(context, c)),
              ),
            ),
    );
  }

  Widget _content(BuildContext context, CityDetails c) {
    final colors = feelsColors(c.current.feels);
    final scheme = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        for (final a in c.alerts)
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFFFF4E5), borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFFF2C38B))),
            child: Row(
              children: [
                Icon(a.type == 'Storm' ? Icons.air : Icons.warning_amber_rounded, color: const Color(0xFFB45309)),
                const SizedBox(width: 10),
                Expanded(child: Text('${a.message}  ·  ${clock(a.time)}', style: const TextStyle(color: Color(0xFF92400E)))),
              ],
            ),
          ),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(22), gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight)),
          child: Column(
            children: [
              Text(temp(c.current.temperature), style: const TextStyle(color: Colors.white, fontSize: 72, fontWeight: FontWeight.w200)),
              Text(c.current.feels, style: const TextStyle(color: Colors.white, fontSize: 18)),
              const SizedBox(height: 4),
              Text(c.current.updatedAt == null ? 'No readings in the last 2 hours' : 'Updated at ${clock(c.current.updatedAt!)}', style: const TextStyle(color: Colors.white70, fontSize: 12)),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _chip(Icons.water_drop_outlined, c.current.humidity == null ? '--' : '${c.current.humidity!.round()}%', 'Humidity'),
                  _chip(Icons.air, c.current.windSpeed == null ? '--' : '${c.current.windSpeed!.round()} km/h', 'Wind'),
                  _chip(Icons.arrow_upward, temp(c.todayMax), 'High'),
                  _chip(Icons.arrow_downward, temp(c.todayMin), 'Low'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Last 24 hours', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                TempChart(points: c.hours, color: colors.first),
                if (c.todayAverage != null)
                  Text('Average today ${c.todayAverage!.toStringAsFixed(1)}°', style: TextStyle(color: scheme.outline, fontSize: 12)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(padding: EdgeInsets.fromLTRB(16, 6, 16, 4), child: Text('Forecast', style: TextStyle(fontWeight: FontWeight.bold))),
                if (c.forecast.isEmpty) const Padding(padding: EdgeInsets.all(16), child: Text('No forecast yet')),
                for (final f in c.forecast)
                  ListTile(
                    dense: true,
                    leading: Icon(conditionIcon(f.condition), color: colors.first),
                    title: Text(dayName(f.date), style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(f.condition),
                    trailing: Text('${temp(f.max)}  /  ${temp(f.min)}', style: const TextStyle(fontSize: 15)),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _chip(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 20),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
      ],
    );
  }
}
