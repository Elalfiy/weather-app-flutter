import 'dart:async';
import 'package:flutter/material.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/services/api.dart';

class WeatherProvider extends ChangeNotifier {
  List<CitySummary> cities = [];
  bool loading = false;
  String? error;
  Timer? _timer;

  void start() {
    load();
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 60), (_) => load(silent: true));
  }

  Future<void> load({bool silent = false}) async {
    if (!silent) {
      loading = true;
      error = null;
      notifyListeners();
    }
    try {
      final res = await Api.dio.get('/cities');
      cities = (res.data as List).map((e) => CitySummary.fromJson(e)).toList();
      error = null;
    } catch (e) {
      error = Api.error(e);
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<CityDetails> details(int id) async {
    final res = await Api.dio.get('/cities/$id');
    return CityDetails.fromJson(res.data);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
