import 'package:flutter/material.dart';
import '../../../data/models/surah_model.dart';
import '../../../data/repositories/quran_repository.dart';

enum QuranStatus { idle, loading, loaded, error }

class QuranProvider extends ChangeNotifier {
  final _repo = QuranRepository();

  List<SurahModel> _all = [];
  List<SurahModel> _filtered = [];
  QuranStatus _status = QuranStatus.idle;
  String _query = '';
  String? _errorMessage;

  List<SurahModel> get surahs => _filtered;
  QuranStatus get status => _status;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _status == QuranStatus.loading;

  Future<void> load() async {
    if (_status == QuranStatus.loaded) return;
    _status = QuranStatus.loading;
    notifyListeners();

    try {
      _all = await _repo.loadSurahs();
      _filtered = List.from(_all);
      _status = QuranStatus.loaded;
    } catch (e) {
      _errorMessage = 'Failed to load Quran data.';
      _status = QuranStatus.error;
    }

    notifyListeners();
  }

  void search(String query) {
    _query = query.trim();
    if (_query.isEmpty) {
      _filtered = List.from(_all);
    } else {
      final lower = _query.toLowerCase();
      _filtered = _all.where((s) {
        return s.nameSimple.toLowerCase().contains(lower) ||
            s.nameArabic.contains(_query) ||
            s.id.toString() == _query;
      }).toList();
    }
    notifyListeners();
  }

  void clearSearch() => search('');
}
