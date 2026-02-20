import 'dart:html' as html;

class AppStorage {
  static Future<void> setString(String key, String value) async {
    html.window.localStorage[key] = value;
  }

  static Future<String?> getString(String key) async {
    return html.window.localStorage[key];
  }

  static Future<void> remove(String key) async {
    html.window.localStorage.remove(key);
  }

  static Future<void> clearAll() async {
    html.window.localStorage.clear();
  }

  static Future<bool> containsKey(String key) async {
    return html.window.localStorage.containsKey(key);
  }
}
