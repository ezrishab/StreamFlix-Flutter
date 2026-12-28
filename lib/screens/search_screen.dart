import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../constants/app_colors.dart';
import '../constants/api_constants.dart';
import '../providers/app_state.dart';
import 'movie_detail_screen.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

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
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.streamflixDarkGrey,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: TextField(
                  controller: _searchController,
                  focusNode: _focusNode,
                  onChanged: (q) => ref.read(appStateProvider.notifier).search(q),
                  style: const TextStyle(fontSize: 14, color: Color(0xFFF5F5F1)),
                  decoration: InputDecoration(
                    hintText: 'Search titles, genres, cast',
                    hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF808080)),
                    prefixIcon: const Icon(Icons.search, color: Color(0xFF808080), size: 22),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? GestureDetector(
                            onTap: () {
                              _searchController.clear();
                              ref.read(appStateProvider.notifier).clearSearch();
                            },
                            child: const Icon(Icons.close, color: Color(0xFF808080), size: 22),
                          )
                        : null,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ),
            Expanded(
              child: state.searchResults.isEmpty
                  ? _buildBrowse(state)
                  : _buildResults(state),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResults(AppState state) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: state.searchResults.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final item = state.searchResults[index];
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
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(4),
                    bottomLeft: Radius.circular(4),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: '${ImageConstants.tmdbImageBase}/w300${item.backdropPath}',
                    width: 140,
                    height: 100,
                    fit: BoxFit.cover,
                    memCacheWidth: 280,
                    placeholder: (context, url) => Container(
                      width: 140, height: 100,
                      color: AppColors.streamflixMediumGrey,
                    ),
                    errorWidget: (context, url, error) => Container(
                      width: 140, height: 100,
                      color: AppColors.streamflixMediumGrey,
                      child: const Icon(Icons.movie, color: Color(0xFF808080)),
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
                          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFFF5F5F1)),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.isTvShow ? 'TV Series' : item.year,
                          style: const TextStyle(fontSize: 11, color: Color(0xFF999999)),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item.overview,
                          style: const TextStyle(fontSize: 11, color: Color(0xFF999999)),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(right: 8),
                  child: Icon(Icons.chevron_right, color: Color(0xFF808080)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBrowse(AppState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Text('Browse by Genre', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFFF5F5F1))),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 2.2,
            ),
            itemCount: state.searchResults.length,
            itemBuilder: (context, index) {
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.streamflixDarkGrey, AppColors.streamflixMediumGrey],
                  ),
                ),
                child: const Center(
                  child: Text('Browse', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFFF5F5F1))),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
