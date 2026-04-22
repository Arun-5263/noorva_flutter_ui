import 'package:flutter/material.dart';
import '../theme/colors.dart';

class BottomInputBar extends StatelessWidget {
  final bool showGuide;

  const BottomInputBar({Key? key, this.showGuide = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Ask Noorva Anything",
            style: TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary.withOpacity(0.5),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildIconButton(
                  assetPath: 'assets/icons/media.png', onPressed: () {}),
              if (showGuide) ...[
                const SizedBox(width: 8),
                _buildGuideButton(),
              ],
              const Spacer(),
              _buildIconButton(
                  assetPath: 'assets/icons/voice.png', onPressed: () {}),
              const SizedBox(width: 8),
              _buildIconButton(assetPath: 'assets/icons/speak.png', onPressed: () {}),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildIconButton(
      {IconData? icon, String? assetPath, required VoidCallback onPressed}) {
    return GestureDetector(
      onTap: onPressed,
      child: Center(
        child: assetPath != null
            ? Image.asset(
                assetPath,
                width: 30,
                height: 30,
              )
            : Icon(icon, size: 20),
      ),
    );
  }

  Widget _buildGuideButton() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.highlight.withOpacity(0.3),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            const Icon(Icons.lightbulb_outline, size: 18),
            const SizedBox(width: 8),
            const Text(
              "Guide",
              style: TextStyle(
                  color: AppColors.textPrimary, fontWeight: FontWeight.w500),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.keyboard_arrow_down, size: 18),
          ],
        ),
      ),
    );
  }
}
