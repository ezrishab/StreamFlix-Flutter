import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../constants/app_colors.dart';
import '../../providers/app_state.dart';
import '../../widgets/movie_poster_card.dart';
import '../movie_detail_screen.dart';

class MyListScreen extends ConsumerWidget {
  const MyListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appStateProvider);
    final myList = state.myList.map((c) => c.toMovie()).toList();

    return Scaffold(
      backgroundColor: AppColors.streamflixBlack,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 22),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'My List',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Color(0xFFF5F5F1)),
                  ),
                ],
              ),
            ),
            if (myList.isEmpty)
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.add_circle_outline, size: 64, color: Color(0xFF808080)),
                      const SizedBox(height: 16),
                      const Text(
                        'Your list is empty',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xFFF5F5F1)),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Add shows and movies to your list\nto watch later.',
                        style: TextStyle(fontSize: 13, color: Color(0xFF999999)),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              )
            else
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 8,
                    childAspectRatio: 2 / 3,
                  ),
                  itemCount: myList.length,
                  itemBuilder: (context, index) {
                    final movie = myList[index];
                    return MoviePosterCard(
                      movie: movie,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => MovieDetailScreen(movie: movie),
                          ),
                        );
                      },
                      showTitle: true,
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
