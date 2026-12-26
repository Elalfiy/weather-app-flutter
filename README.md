# Weather Stations (Flutter)

Mobile app for [weather-station-api](https://github.com/Elalfiy/weather-station-api). It shows the live weather that ESP32 stations send
(the station code is project 11 in [esp32-iot-series](https://github.com/Elalfiy/esp32-iot-series)).

**Built with:** Flutter, Dart, Provider, Dio, CustomPainter, Material 3

## Screens

- **Cities:** every city in a card with its current temperature, condition, today's high and low and humidity.
  The card color follows how the weather feels (cold, mild, warm, hot, very hot). The list refreshes by itself every minute and with pull to refresh
- **City:** heat and storm alerts, current temperature, humidity, wind, high and low,
  a chart of the last 24 hours drawn with CustomPainter, today's average and the forecast

## How to run

1. Run [weather-station-api](https://github.com/Elalfiy/weather-station-api) first (it listens on `http://localhost:5160`)
2. Then:

```
flutter pub get
flutter run -d chrome
```

On the Android emulator the computer is `10.0.2.2`:

```
flutter run --dart-define=API_URL=http://10.0.2.2:5160
```

The app doesn't need a login: the weather is public. To see the numbers change, send a reading with the demo station key
`cairo-station-key-0001` (see the API README), then pull to refresh.
