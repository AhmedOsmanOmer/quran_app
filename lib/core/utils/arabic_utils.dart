import 'package:arabic_numbers/arabic_numbers.dart';

abstract final class ArabicUtils {
  static final _converter = ArabicNumbers();

  static String toArabicNumeral(int number) => _converter.convert(number);

  static const String bismillah =
      'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ';

  /// Surah 9 (At-Tawbah) is the only chapter without Bismillah.
  static bool hasBismillah(int surahId) => surahId != 9;
}
