import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/colors.dart';
import '../../../data/models/surah_model.dart';
import '../../reader/screens/reader_screen.dart';
import '../providers/quran_provider.dart';
import '../widgets/surah_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchCtrl = TextEditingController();
  bool _searching = false;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _toggleSearch() {
    setState(() {
      _searching = !_searching;
      if (!_searching) {
        _searchCtrl.clear();
        context.read<QuranProvider>().clearSearch();
      }
    });
  }

  void _openReader(SurahModel surah) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ReaderScreen(surah: surah)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerScrolled) => [
          _buildAppBar(innerScrolled),
          if (_searching) _buildSearchBar(),
        ],
        body: Consumer<QuranProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            }

            if (provider.status == QuranStatus.error) {
              return _ErrorView(onRetry: provider.load);
            }

            final surahs = provider.surahs;

            if (surahs.isEmpty) {
              return const Center(
                child: Text(
                  'No surahs found',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: surahs.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (_, i) => SurahTile(
                surah: surahs[i],
                onTap: () => _openReader(surahs[i]),
              ),
            );
          },
        ),
      ),
    );
  }

  SliverAppBar _buildAppBar(bool innerScrolled) {
    return SliverAppBar(
      expandedHeight: 150,
      pinned: true,
      floating: false,
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.only(left: 20, bottom: 14),
        title: AnimatedOpacity(
          opacity: innerScrolled ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 200),
          child: const Text(
            'القرآن الكريم',
            style: TextStyle(
              fontFamily: 'Amiri',
              fontSize: 20,
              color: Colors.white,
            ),
          ),
        ),
        background: Container(
          color: AppColors.primary,
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 56),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'القرآن الكريم',
                style: TextStyle(
                  fontFamily: 'Amiri',
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'The Noble Quran · 114 Surahs',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withValues(alpha: 0.65),
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        IconButton(
          tooltip: _searching ? 'Close search' : 'Search',
          icon: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: Icon(
              _searching ? Icons.close_rounded : Icons.search_rounded,
              key: ValueKey(_searching),
            ),
          ),
          onPressed: _toggleSearch,
        ),
      ],
    );
  }

  SliverToBoxAdapter _buildSearchBar() {
    return SliverToBoxAdapter(
      child: Container(
        color: AppColors.primary,
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: TextField(
          controller: _searchCtrl,
          autofocus: true,
          style: const TextStyle(color: Colors.white),
          cursorColor: Colors.white,
          decoration: InputDecoration(
            hintText: 'Search surahs…',
            hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
            prefixIcon:
                Icon(Icons.search, color: Colors.white.withValues(alpha: 0.6)),
            filled: true,
            fillColor: Colors.white.withValues(alpha: 0.14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
          onChanged: (q) => context.read<QuranProvider>().search(q),
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final VoidCallback onRetry;

  const _ErrorView({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline_rounded,
              size: 48, color: AppColors.textSecondary),
          const SizedBox(height: 16),
          const Text(
            'Failed to load Quran data',
            style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 12),
          TextButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}
