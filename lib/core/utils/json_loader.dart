import 'dart:convert';
import 'package:flutter/services.dart';

class JsonLoader {
  /// Load JSON from assets
  static Future<dynamic> loadAssetJson(String assetPath) async {
    final raw = await rootBundle.loadString(assetPath);
    return json.decode(raw);
  }
}
