import 'verse_model.dart';

enum RevelationPlace { meccan, medinan }

class SurahModel {
  final int id;
  final String nameSimple;
  final String nameArabic;
  final RevelationPlace revelationPlace;
  final int versesCount;
  final List<VerseModel> verses;

  const SurahModel({
    required this.id,
    required this.nameSimple,
    required this.nameArabic,
    required this.revelationPlace,
    required this.versesCount,
    required this.verses,
  });

  factory SurahModel.fromJson(Map<String, dynamic> json) {
    final place = (json['revelation_place'] as String).toLowerCase();
    return SurahModel(
      id: json['id'] as int,
      nameSimple: json['name_simple'] as String,
      nameArabic: json['name_arabic'] as String,
      revelationPlace:
          place == 'meccan' ? RevelationPlace.meccan : RevelationPlace.medinan,
      versesCount: json['verses_count'] as int,
      verses: (json['verses'] as List)
          .map((v) => VerseModel.fromJson(v as Map<String, dynamic>))
          .toList(),
    );
  }
}
