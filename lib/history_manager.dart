import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class HistoryManager {
  static const _key = "chat_history";

  static Future<void> saveMessage(String user, String response) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList(_key) ?? [];

    final newEntry = jsonEncode({"user": user, "response": response});
    history.add(newEntry);

    await prefs.setStringList(_key, history);
  }

  static Future<List<Map<String, String>>> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList(_key) ?? [];
    return history
        .map((item) => Map<String, String>.from(jsonDecode(item)))
        .toList();
  }

  static Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
