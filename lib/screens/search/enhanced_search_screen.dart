import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../constants/app_colors.dart';
import '../../constants/api_constants.dart';
import '../../models/content_item.dart';
import '../../providers/app_state.dart';
import '../movie_detail_screen.dart';

class EnhancedSearchScreen extends ConsumerStatefulWidget {
  const EnhancedSearchScreen({super.key});

  @override
  ConsumerState<EnhancedSearchScreen> createState() => _EnhancedSearchScreenState();
}

class _EnhancedSearchScreenState extends ConsumerState<EnhancedSearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  String _selectedFilter = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(appStateProvider);

    return Scaffold(
      backgroundColor: AppColors.streamflixBlack,
      body: SafeArea(
        child: Column(
          children: [
            _buildSearchBar(state),
            if (state.currentQuery.isEmpty) _buildFilterChips(),
            Expanded(
              child: state.currentQuery.isEmpty
                  ? _buildBrowseSection(state)
                  : _buildResultsSection(state),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar(AppState state) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Column(
        children: [
          Container(
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.streamflixDarkGrey,
              borderRadius: BorderRadius.circular(4),
            ),
            child: TextField(
              controller: _searchController,
              focusNode: _focusNode,
              onChanged: (q) => ref.read(appStateProvider.notifier).search(q),
              style: const TextStyle(fontSize: 14, color: AppColors.streamflixWhite),
              decoration: InputDecoration(
                hintText: 'Search titles, genres, cast',
                hintStyle: const TextStyle(fontSize: 13, color: AppColors.streamflixLightGrey),
                prefixIcon: const Icon(Icons.search, color: AppColors.streamflixLightGrey, size: 22),
                suffixIcon: _searchController.text.isNotEmpty
                    ? GestureDetector(
                        onTap: () {
                          _searchController.clear();
                          ref.read(appStateProvider.notifier).clearSearch();
                          _focusNode.unfocus();
                        },
                        child: const Icon(Icons.close, color: AppColors.streamflixLightGrey, size: 22),
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
          if (state.currentQuery.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                children: ['All', 'Movies', 'Series'].map((f) {
                  final isActive = _selectedFilter == f;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(f),
                      selected: isActive,
                      selectedColor: AppColors.streamflixRed,
                      backgroundColor: AppColors.streamflixDarkGrey,
                      labelStyle: TextStyle(
                        color: isActive ? Colors.white : AppColors.streamflixLightGrey,
                        fontSize: 12,
                      ),
                      onSelected: (_) {
                        setState(() => _selectedFilter = f);
                        ref.read(appStateProvider.notifier).setSearchFilter(f);
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return const SizedBox.shrink();
  }

  Widget _buildBrowseSection(AppState state) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (state.searchHistory.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Recent Searches', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.streamflixWhite)),
                  GestureDetector(
                    onTap: () => ref.read(appStateProvider.notifier).clearSearchHistory(),
                    child: const Text('Clear All', style: TextStyle(fontSize: 13, color: AppColors.streamflixRed)),
                  ),
                ],
              ),
            ),
            ...state.searchHistory.take(5).map((q) => ListTile(
              leading: const Icon(Icons.history, color: AppColors.streamflixLightGrey, size: 20),
              title: Text(q, style: const TextStyle(fontSize: 14, color: AppColors.streamflixWhite)),
              trailing: GestureDetector(
                onTap: () => ref.read(appStateProvider.notifier).removeSearchHistory(q),
                child: const Icon(Icons.close, color: AppColors.streamflixLightGrey, size: 18),
              ),
              onTap: () {
                _searchController.text = q;
                ref.read(appStateProvider.notifier).search(q);
              },
            )),
            const Divider(color: AppColors.streamflixDarkGrey),
          ],
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Text('Browse by Genre', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.streamflixWhite)),
          ),
          _buildGenreGrid(),
        ],
      ),
    );
  }

  Widget _buildGenreGrid() {
    final genres = [
      ('Action', Icons.local_fire_department, Colors.red),
      ('Comedy', Icons.emoji_emotions, Colors.amber),
      ('Horror', Icons.nightlight_round, Colors.purple),
      ('Sci-Fi', Icons.rocket_launch, Colors.cyan),
      ('Romance', Icons.favorite, Colors.pink),
      ('Anime', Icons.animation, Colors.orange),
      ('Kids', Icons.child_care, Colors.green),
      ('Documentaries', Icons.camera_alt, Colors.blue),
      ('Thriller', Icons.psychology, Colors.deepPurple),
      ('Drama', Icons.theater_comedy, Colors.teal),
      ('Crime', Icons.gavel, Colors.brown),
      ('Fantasy', Icons.auto_awesome, Colors.indigo),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 2.0,
      ),
      itemCount: genres.length,
      itemBuilder: (context, index) {
        final (name, icon, color) = genres[index];
        return GestureDetector(
          onTap: () {
            _searchController.text = name;
            ref.read(appStateProvider.notifier).search(name);
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [color.withValues(alpha: 0.3), color.withValues(alpha: 0.1)],
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(width: 8),
                Text(
                  name,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.streamflixWhite),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildResultsSection(AppState state) {
    if (state.searchResults.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, color: AppColors.streamflixLightGrey.withValues(alpha: 0.5), size: 64),
            const SizedBox(height: 16),
            const Text('No results found', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.streamflixWhite)),
            const SizedBox(height: 8),
            Text(
              'Try searching for something else',
              style: TextStyle(fontSize: 14, color: AppColors.streamflixLightGrey.withValues(alpha: 0.7)),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: state.searchResults.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) => _buildResultItem(state.searchResults[index]),
    );
  }

  Widget _buildResultItem(ContentItem item) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => MovieDetailScreen(movie: item.toMovie())),
        );
      },
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: AppColors.streamflixDarkGrey,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                bottomLeft: Radius.circular(8),
              ),
              child: CachedNetworkImage(
                imageUrl: '${ImageConstants.tmdbImageBase}/w300${item.backdropPath}',
                width: 140,
                height: 100,
                fit: BoxFit.cover,
                memCacheWidth: 280,
                placeholder: (context, url) => Container(width: 140, height: 100, color: AppColors.streamflixMediumGrey),
                errorWidget: (context, url, error) => Container(
                  width: 140, height: 100, color: AppColors.streamflixMediumGrey,
                  child: const Icon(Icons.movie, color: AppColors.streamflixLightGrey),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item.displayTitle,
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.streamflixWhite),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(item.isTvShow ? Icons.tv : Icons.movie, size: 14, color: AppColors.streamflixLightGrey),
                        const SizedBox(width: 4),
                        Text(
                          item.isTvShow ? 'TV Series' : item.year,
                          style: const TextStyle(fontSize: 11, color: AppColors.streamflixLightGrey),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.streamflixLightGrey),
                            borderRadius: BorderRadius.circular(2),
                          ),
                          child: Text(
                            item.maturityRating,
                            style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w600, color: AppColors.streamflixLightGrey),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.overview,
                      style: const TextStyle(fontSize: 11, color: AppColors.streamflixLightGrey),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(right: 8),
              child: Icon(Icons.chevron_right, color: AppColors.streamflixLightGrey),
            ),
          ],
        ),
      ),
    );
  }
}
