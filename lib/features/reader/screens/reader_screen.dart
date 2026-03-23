import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/utils/arabic_utils.dart';
import '../../../data/models/surah_model.dart';
import '../widgets/verse_card.dart';

class ReaderScreen extends StatefulWidget {
  final SurahModel surah;

  const ReaderScreen({super.key, required this.surah});

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  final _scrollCtrl = ScrollController();
  double _fontSize = 24;
  bool _showFab = false;

  @override
  void initState() {
    super.initState();
    _scrollCtrl.addListener(() {
      final show = _scrollCtrl.offset > 400;
      if (show != _showFab) setState(() => _showFab = show);
    });
  }

  @override
  void dispose() {
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _scrollToTop() {
    _scrollCtrl.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final surah = widget.surah;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        controller: _scrollCtrl,
        slivers: [
          // ── App bar ───────────────────────────────────────────
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            elevation: 0,
            title: Column(
              children: [
                Text(
                  surah.nameSimple,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${surah.versesCount} verses',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.65),
                  ),
                ),
              ],
            ),
            actions: [
              PopupMenuButton<double>(
                icon: const Icon(Icons.text_fields_rounded),
                tooltip: 'Font size',
                onSelected: (size) => setState(() => _fontSize = size),
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 20, child: Text('Small')),
                  PopupMenuItem(value: 24, child: Text('Medium')),
                  PopupMenuItem(value: 28, child: Text('Large')),
                  PopupMenuItem(value: 32, child: Text('Extra large')),
                ],
              ),
            ],
          ),

          // ── Chapter header card ───────────────────────────────
          SliverToBoxAdapter(
            child: _ChapterHeader(surah: surah),
          ),

          // ── Verses ────────────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (_, i) => VerseCard(
                  verse: surah.verses[i],
                  fontSize: _fontSize,
                ),
                childCount: surah.verses.length,
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: AnimatedSlide(
        offset: _showFab ? Offset.zero : const Offset(0, 1.5),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        child: AnimatedOpacity(
          opacity: _showFab ? 1 : 0,
          duration: const Duration(milliseconds: 300),
          child: FloatingActionButton.small(
            onPressed: _scrollToTop,
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            tooltip: 'Back to top',
            child: const Icon(Icons.keyboard_arrow_up_rounded),
          ),
        ),
      ),
    );
  }
}

class _ChapterHeader extends StatelessWidget {
  final SurahModel surah;

  const _ChapterHeader({required this.surah});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          // Arabic name
          Text(
            surah.nameArabic,
            style: const TextStyle(
              fontFamily: 'Amiri',
              fontSize: 38,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            surah.nameSimple,
            style: TextStyle(
              fontSize: 16,
              color: Colors.white.withValues(alpha: 0.75),
            ),
          ),

          // Bismillah (all surahs except At-Tawbah, surah 9)
          if (ArabicUtils.hasBismillah(surah.id)) ...[
            const SizedBox(height: 24),
            Divider(color: Colors.white.withValues(alpha: 0.2), height: 1),
            const SizedBox(height: 24),
            const Text(
              ArabicUtils.bismillah,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'AmiriQuran',
                fontSize: 22,
                color: Colors.white,
                height: 2.0,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
