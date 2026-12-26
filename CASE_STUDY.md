# Case Study: Weather Stations App

## The problem

The farming company's weather stations send their readings to the API, but the engineers in the field need to see
the weather of every city and the warnings on their phones.

## The solution

A light mobile app that reads the public weather endpoints of the API.

## How it works

- One provider loads the cities, refreshes them every 60 seconds in the background and stops the timer when it is closed
- The city screen loads its own details: current weather, last 24 hours, forecast and alerts
- The 24 hours chart is drawn by hand with CustomPainter: a smooth line, a soft area under it and labels every few hours
- Colors and icons come from small pure functions (how it feels and the condition), which are covered by unit tests
- If the server can't be reached the app says so and shows a retry button
