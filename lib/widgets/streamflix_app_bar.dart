import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

class StreamFlixAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool showBackButton;
  final String? title;
  final VoidCallback? onBackPressed;
  final Color backgroundColor;
  final Widget? action;

  const StreamFlixAppBar({
    super.key,
    this.showBackButton = false,
    this.title,
    this.onBackPressed,
    this.backgroundColor = AppColors.transparent,
    this.action,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top,
        left: 16,
        right: 16,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            backgroundColor == AppColors.transparent
                ? AppColors.pureBlack.withValues(alpha: 0.7)
                : backgroundColor,
            AppColors.transparent,
          ],
        ),
      ),
      child: Row(
        children: [
          if (showBackButton)
            GestureDetector(
              onTap: onBackPressed ?? () => Navigator.of(context).pop(),
              child: const Padding(
                padding: EdgeInsets.only(right: 16),
                child: Icon(
                  Icons.arrow_back_ios_new,
                  color: AppColors.streamflixWhite,
                  size: 22,
                ),
              ),
            ),
          if (!showBackButton) ...[
            ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [AppColors.streamflixRed, AppColors.streamflixRed],
              ).createShader(bounds),
              child: const Text(
                'N',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 8),
          ],
          if (title != null)
            Text(
              title!,
              style: AppTextStyles.titleLarge,
            ),
          const Spacer(),
          ?action,
          if (!showBackButton) ...[
            const Icon(
              Icons.cast,
              color: AppColors.streamflixWhite,
              size: 24,
            ),
            const SizedBox(width: 20),
            const Icon(
              Icons.notifications_outlined,
              color: AppColors.streamflixWhite,
              size: 24,
            ),
          ],
        ],
      ),
    );
  }
}
