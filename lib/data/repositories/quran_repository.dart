import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/surah_model.dart';

class QuranRepository {
  static const _assetPath = 'assets/quran.json';

  Future<List<SurahModel>> loadSurahs() async {
    final raw = await rootBundle.loadString(_assetPath);
    final json = jsonDecode(raw) as Map<String, dynamic>;
    final chapters = json['chapters'] as List;
    return chapters
        .map((c) => SurahModel.fromJson(c as Map<String, dynamic>))
        .toList();
  }
}
