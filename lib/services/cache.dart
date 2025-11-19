import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:test5/models/user.dart';

class Cache {
  static const String cacheKey = 'users_cache';

  Future<void> cacheUsers(List<User> users) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = json.encode(users.map((u) => u.toJson()).toList());
      await prefs.setString(cacheKey, jsonString);
    } catch (e) {
      print('Error caching users: $e');
    }
  }

  Future<List<User>?> getCachedUsers() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(cacheKey);

      if (jsonString != null) {
        List<dynamic> jsonData = json.decode(jsonString);
        return jsonData.map((json) => User.fromJson(json)).toList();
      }
    } catch (e) {
      print('Error getting cached users: $e');
    }
    return null;
  }

  Future<void> clearCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(cacheKey);
    } catch (e) {
      print('Error clearing cache: $e');
    }
  }
}
