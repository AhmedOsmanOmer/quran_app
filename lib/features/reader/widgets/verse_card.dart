import 'package:arabic_numbers/arabic_numbers.dart';
import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../data/models/verse_model.dart';

class VerseCard extends StatelessWidget {
  final VerseModel verse;
  final double fontSize;

  const VerseCard({super.key, required this.verse, required this.fontSize});

  @override
  Widget build(BuildContext context) {
    final arabicNum = ArabicNumbers().convert(verse.id);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Verse number badge
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    arabicNum,
                    style: const TextStyle(
                      fontFamily: 'Amiri',
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 14),

            // Verse text
            Text(
              verse.text,
              textAlign: TextAlign.justify,
              style: TextStyle(
                fontFamily: 'AmiriQuran',
                fontSize: fontSize,
                height: 2.1,
                color: AppColors.textPrimary,
                wordSpacing: 3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
