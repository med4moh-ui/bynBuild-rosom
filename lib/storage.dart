import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'models.dart';

class Storage {
  static const _k = 'mukhattit_v1';
  static Future<void> save(WFProject p) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_k, jsonEncode(p.toJson()));
  }

  static Future<WFProject?> load() async {
    final sp = await SharedPreferences.getInstance();
    final raw = sp.getString(_k);
    if (raw == null) return null;
    try {
      return WFProject.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  static Future<void> clear() async {
    final sp = await SharedPreferences.getInstance();
    await sp.remove(_k);
  }
}