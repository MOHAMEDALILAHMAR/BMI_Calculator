import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/bmi_history.dart';
import '../model/user_profile.dart';

class StorageService {
  static const String _historyKey = 'bmi_history';
  static const String _profileKey = 'user_profile';

  static Future<void> saveBMIHistory(BMIHistory history) async {
    final prefs = await SharedPreferences.getInstance();
    final histories = await getBMIHistory();
    histories.add(history);
    final jsonList = histories.map((h) => jsonEncode(h.toJson())).toList();
    await prefs.setStringList(_historyKey, jsonList);
  }

  static Future<List<BMIHistory>> getBMIHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_historyKey) ?? [];
    return jsonList
        .map((json) => BMIHistory.fromJson(jsonDecode(json)))
        .toList()
        .reversed
        .toList(); // Most recent first
  }

  static Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_historyKey);
  }

  static Future<void> toggleFavorite(int index) async {
    final prefs = await SharedPreferences.getInstance();
    final histories = await getBMIHistory();
    if (index < histories.length) {
      histories[index].isFavorite = !histories[index].isFavorite;
      final jsonList = histories.map((h) => jsonEncode(h.toJson())).toList();
      await prefs.setStringList(_historyKey, jsonList);
    }
  }

  static Future<void> saveUserProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_profileKey, jsonEncode(profile.toJson()));
  }

  static Future<UserProfile> getUserProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(_profileKey);
    if (json != null) {
      return UserProfile.fromJson(jsonDecode(json));
    }
    return UserProfile(
      name: 'User',
      age: 25,
      gender: 'Other',
      targetWeight: 70,
    );
  }

  static Future<List<BMIHistory>> getFavorites() async {
    final histories = await getBMIHistory();
    return histories.where((h) => h.isFavorite).toList();
  }
}
