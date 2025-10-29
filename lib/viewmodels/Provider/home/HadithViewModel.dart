import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HadithViewModel extends ChangeNotifier {
  List<dynamic> _hadiths = [];
  List<dynamic> get hadiths => _hadiths;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> fetchHadiths() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(Uri.parse(
          'https://cdn.jsdelivr.net/gh/fawazahmed0/hadith-api@1/editions/eng-bukhari.json'));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _hadiths = data['hadiths'];
      } else {
        print('Failed to load hadiths');
      }
    } catch (e) {
      print(e);
    }

    _isLoading = false;
    notifyListeners();
  }
}

