import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class TopTenPage extends StatelessWidget {
  const TopTenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.streamflixBlack,
      appBar: AppBar(
        backgroundColor: AppColors.streamflixBlack,
        title: const Text('Top 10', style: TextStyle(fontWeight: FontWeight.w700)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 16),
        itemCount: 10,
        itemBuilder: (context, index) => _buildTopTenItem(index + 1),
      ),
    );
  }

  Widget _buildTopTenItem(int rank) {
    return Container(
      height: 120,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 60,
            child: Text(
              '$rank',
              style: TextStyle(
                fontSize: rank < 10 ? 48 : 36,
                fontWeight: FontWeight.w900,
                color: Colors.white.withValues(alpha: 0.15),
                letterSpacing: -2,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.streamflixDarkGrey,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
