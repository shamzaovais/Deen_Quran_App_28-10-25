import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

class PrayerViewModel extends ChangeNotifier {
  Map<String, dynamic> _prayerTimes = {};
  Map<String, dynamic> get prayerTimes => _prayerTimes;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> fetchPrayerTimes() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Get the user's current location
      Position position = await _determinePosition();

      // Fetch the prayer times from the API
      final response = await http.get(Uri.parse(
          'https://muslimsalat.com/${position.latitude},${position.longitude}.json?key=123456789'));

      if (response.statusCode == 200) {
        // Parse the response and update the prayer times list
        final data = jsonDecode(response.body);
        _prayerTimes = data['items'][0];
      } else {
        // Handle the error
        print('Failed to load prayer times');
      }
    } catch (e) {
      // Handle the error
      print(e);
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    return await Geolocator.getCurrentPosition();
  }
}
