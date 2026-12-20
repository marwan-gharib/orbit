import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/extensions/context_extensions.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_button.dart';
import 'package:orbit/core/widgets/app_text_field.dart';

/// Bottom sheet that asks for an optional comment before a request is
/// approved or refused; pops the comment (possibly empty) on confirm.
class LeaveReviewSheet extends StatefulWidget {
  const LeaveReviewSheet({
    required this.title,
    required this.confirmLabel,
    required this.destructive,
    super.key,
  });

  final String title;
  final String confirmLabel;
  final bool destructive;

  /// Returns the comment, or `null` when the sheet is dismissed.
  static Future<String?> show(
    BuildContext context, {
    required String title,
    required String confirmLabel,
    bool destructive = false,
  }) => AppBottomSheet.show<String>(
    context: context,
    isScrollControlled: true,
    builder: (_) => LeaveReviewSheet(
      title: title,
      confirmLabel: confirmLabel,
      destructive: destructive,
    ),
  );

  @override
  State<LeaveReviewSheet> createState() => _LeaveReviewSheetState();
}

class _LeaveReviewSheetState extends State<LeaveReviewSheet> {
  final TextEditingController _comment = TextEditingController();

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.t.hr.leave.actions;

    return Padding(
      padding: EdgeInsets.only(bottom: context.viewInsets.bottom),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: AppSpacing.page,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.title,
                style: context.textStyles.titleLarge,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _comment,
                label: l.commentLabel,
                minLines: 2,
                maxLines: 4,
                textCapitalization: TextCapitalization.sentences,
              ),
              SizedBox(height: AppSpacing.md),
              AppButton.filled(
                label: widget.confirmLabel,
                destructive: widget.destructive,
                onPressed: () => context.pop(_comment.text.trim()),
              ),
              SizedBox(height: AppSpacing.xs),
              AppButton.text(label: l.back, onPressed: () => context.pop()),
            ],
          ),
        ),
      ),
    );
  }
}
