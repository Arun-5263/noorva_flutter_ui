import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../chat/presentation/pages/chat_page.dart';

/// A card displaying a priority conversation prompt that navigates to the ChatPage.
class PriorityConversationCard extends StatelessWidget {
  const PriorityConversationCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ChatPage()),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.cardColor.withOpacity(0.9),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.border, width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.highlight.withOpacity(0.4),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                "Priority conversation",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(
                  child: Text(
                    "Help me plan my weekend\nmarathon",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      height: 1.3,
                    ),
                  ),
                ),
                const Icon(Icons.arrow_outward, color: Colors.white, size: 24),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              "A wise choice—preparation shapes endurance. Let us structure your weekend with care.",
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: index == 0 ? Colors.white : AppColors.highlight,
                  ),
                );
              }),
            )
          ],
        ),
      ),
    );
  }
}
