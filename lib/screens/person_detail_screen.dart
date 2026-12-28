import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class PersonDetailScreen extends StatelessWidget {
  final int personId;
  final String? personName;

  const PersonDetailScreen({
    super.key,
    required this.personId,
    this.personName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.streamflixBlack,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: AppColors.streamflixBlack,
            leading: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: AppColors.streamflixDarkGrey,
                child: const Center(
                  child: Icon(Icons.person, color: Color(0xFF555555), size: 80),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    personName ?? 'Person',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.streamflixDarkGrey,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'Detailed person information is not available with the current API. Try tapping on a movie to see its full details, cast, and ratings.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF999999),
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
