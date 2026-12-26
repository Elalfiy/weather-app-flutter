double? _d(dynamic v) => v == null ? null : (v as num).toDouble();

class Current {
  final double? temperature;
  final double? humidity;
  final double? windSpeed;
  final String feels;
  final DateTime? updatedAt;

  Current({this.temperature, this.humidity, this.windSpeed, required this.feels, this.updatedAt});

  factory Current.fromJson(Map<String, dynamic> j) => Current(
        temperature: _d(j['temperature']),
        humidity: _d(j['humidity']),
        windSpeed: _d(j['windSpeed']),
        feels: j['feels'] ?? '',
        updatedAt: j['updatedAt'] == null ? null : DateTime.parse(j['updatedAt']),
      );
}

class CitySummary {
  final int id;
  final String name;
  final String country;
  final Current current;
  final String condition;
  final double? todayMin;
  final double? todayMax;

  CitySummary({required this.id, required this.name, required this.country, required this.current, required this.condition, this.todayMin, this.todayMax});

  factory CitySummary.fromJson(Map<String, dynamic> j) => CitySummary(
        id: j['id'],
        name: j['name'],
        country: j['country'] ?? '',
        current: Current.fromJson(j['current']),
        condition: j['condition'] ?? '',
        todayMin: _d(j['todayMin']),
        todayMax: _d(j['todayMax']),
      );
}

class HourPoint {
  final String hour;
  final double temperature;

  HourPoint(this.hour, this.temperature);
}

class ForecastDay {
  final DateTime date;
  final double min;
  final double max;
  final String condition;

  ForecastDay(this.date, this.min, this.max, this.condition);
}

class WeatherAlert {
  final DateTime time;
  final String type;
  final String message;

  WeatherAlert(this.time, this.type, this.message);
}

class CityDetails {
  final int id;
  final String name;
  final Current current;
  final double? todayMin;
  final double? todayMax;
  final double? todayAverage;
  final List<HourPoint> hours;
  final List<ForecastDay> forecast;
  final List<WeatherAlert> alerts;

  CityDetails({
    required this.id,
    required this.name,
    required this.current,
    this.todayMin,
    this.todayMax,
    this.todayAverage,
    required this.hours,
    required this.forecast,
    required this.alerts,
  });

  factory CityDetails.fromJson(Map<String, dynamic> j) => CityDetails(
        id: j['id'],
        name: j['name'],
        current: Current.fromJson(j['current']),
        todayMin: _d(j['today']['min']),
        todayMax: _d(j['today']['max']),
        todayAverage: _d(j['today']['average']),
        hours: (j['hours'] as List).map((h) => HourPoint(h['hour'], (h['temperature'] as num).toDouble())).toList(),
        forecast: (j['forecast'] as List)
            .map((f) => ForecastDay(DateTime.parse(f['date']), (f['min'] as num).toDouble(), (f['max'] as num).toDouble(), f['condition'] ?? ''))
            .toList(),
        alerts: (j['alerts'] as List).map((a) => WeatherAlert(DateTime.parse(a['time']), a['type'], a['message'])).toList(),
      );
}
