import 'package:flutter/material.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/services/look.dart';

class CityCard extends StatelessWidget {
  final CitySummary city;
  final VoidCallback onTap;

  const CityCard({super.key, required this.city, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = feelsColors(city.current.feels);
    return Material(
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: Ink(
        decoration: BoxDecoration(gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight)),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(city.name, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 2),
                      Text(
                        city.current.updatedAt == null ? 'No recent readings' : 'Updated ${clock(city.current.updatedAt!)}',
                        style: const TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Icon(conditionIcon(city.condition), color: Colors.white, size: 18),
                          const SizedBox(width: 6),
                          Text(city.condition.isEmpty ? city.current.feels : city.condition, style: const TextStyle(color: Colors.white)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        [
                          if (city.todayMax != null) 'H ${temp(city.todayMax)}  L ${temp(city.todayMin)}',
                          if (city.current.humidity != null) '${city.current.humidity!.round()}% humidity',
                        ].join('  ·  '),
                        style: const TextStyle(color: Colors.white70, fontSize: 12.5),
                      ),
                    ],
                  ),
                ),
                Text(temp(city.current.temperature), style: const TextStyle(color: Colors.white, fontSize: 52, fontWeight: FontWeight.w300)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
