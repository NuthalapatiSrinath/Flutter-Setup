import 'dart:html' as html;

String? getBearerToken() {
  final token = html.window.localStorage['token'];
  if (token == null || token.isEmpty) return null;
  return 'Bearer $token';
}
