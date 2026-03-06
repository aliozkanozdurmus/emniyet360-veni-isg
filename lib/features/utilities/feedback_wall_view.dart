import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class FeedbackWallView extends StatefulWidget {
  const FeedbackWallView({super.key});

  @override
  State<FeedbackWallView> createState() => _FeedbackWallViewState();
}

class _FeedbackWallViewState extends State<FeedbackWallView> {
  final List<_FeedbackItem> _items = [
    _FeedbackItem('Best Practice', 'Shared a new equipment inspection checklist', 12),
    _FeedbackItem('Suggestion', 'Scaffold inspection frequency should be increased', 5),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Feedback Wall')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.feedbackWall,
        child: ListView.separated(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          itemBuilder: (context, index) {
            final item = _items[index];
            return Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: context.surfaceVariant,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: context.outline),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
                  const SizedBox(height: AppSpacing.xs),
                  Text(item.body, style: TextStyle(color: context.textSecondary)),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          HapticFeedback.selectionClick();
                          setState(() => item.votes++);
                        },
                        icon: const Icon(Icons.thumb_up_outlined, color: AppColors.primary),
                      ),
                      Text('${item.votes}', style: TextStyle(color: context.textPrimary)),
                    ],
                  ),
                ],
              ),
            );
          },
          separatorBuilder: (context, index) => const SizedBox(height: AppSpacing.md),
          itemCount: _items.length,
        ),
      ),
    );
  }
}

class _FeedbackItem {
  _FeedbackItem(this.title, this.body, this.votes);

  final String title;
  final String body;
  int votes;
}
