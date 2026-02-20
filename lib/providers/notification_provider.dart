import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../env.dart';
import '../utils/app_storage.dart';
import 'dart:convert';

class NotificationProvider extends ChangeNotifier {
  int _count = 0;
  int get count => _count;

  Future<void> fetchCount() async {
    final token = await AppStorage.getString('token');
    final uri = Uri.parse('${apiBaseUrl}customer/notifications/in-app/count');
    try {
      final response = await http.get(
        uri,
        headers: token != null ? {'Authorization': token} : {},
      );
      if (response.statusCode == 200) {
        final decoded = response.body.isNotEmpty ? response.body : '{}';
        final data = decoded.isNotEmpty
            ? (decoded.startsWith('{')
                  ? (jsonDecode(decoded) as Map<String, dynamic>)
                  : {})
            : {};
        _count = data['count'] ?? 0;
        notifyListeners();
      }
    } catch (_) {
      // Optionally handle error
    }
  }
}
