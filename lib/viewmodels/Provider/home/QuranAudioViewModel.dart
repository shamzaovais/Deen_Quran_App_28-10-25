import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class QuranAudioViewModel extends ChangeNotifier {
  List<dynamic> _audioEditions = [];
  List<dynamic> get audioEditions => _audioEditions;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> fetchAudioEditions() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(Uri.parse(
          'http://api.alquran.cloud/v1/edition?format=audio&type=versebyverse'));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _audioEditions = data['data'];
      } else {
        print('Failed to load audio editions');
      }
    } catch (e) {
      print(e);
    }

    _isLoading = false;
    notifyListeners();
  }
}
