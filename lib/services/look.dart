import 'package:flutter/material.dart';

List<Color> feelsColors(String feels) {
  switch (feels) {
    case 'Very hot':
      return const [Color(0xFFB4533C), Color(0xFFD9824B)];
    case 'Hot':
      return const [Color(0xFFC0703A), Color(0xFFDDA15E)];
    case 'Warm':
      return const [Color(0xFF3E7C8C), Color(0xFF6FA7A8)];
    case 'Mild':
      return const [Color(0xFF3F6E9E), Color(0xFF6E9CC4)];
    case 'Cold':
      return const [Color(0xFF3D4F7D), Color(0xFF6879A8)];
    default:
      return const [Color(0xFF6B7280), Color(0xFF9CA3AF)];
  }
}

IconData conditionIcon(String condition) {
  final c = condition.toLowerCase();
  if (c.contains('storm') || c.contains('thunder')) return Icons.thunderstorm_outlined;
  if (c.contains('rain')) return Icons.water_drop_outlined;
  if (c.contains('partly')) return Icons.wb_cloudy_outlined;
  if (c.contains('cloud')) return Icons.cloud_outlined;
  if (c.contains('wind')) return Icons.air;
  if (c.contains('sun') || c.contains('clear') || c.contains('hot')) return Icons.wb_sunny_outlined;
  return Icons.thermostat;
}

String temp(double? v) => v == null ? '--' : '${v.round()}°';

String dayName(DateTime d) {
  final today = DateTime.now();
  if (d.year == today.year && d.month == today.month && d.day == today.day) return 'Today';
  const names = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  return names[d.weekday - 1];
}

String clock(DateTime d) => '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
