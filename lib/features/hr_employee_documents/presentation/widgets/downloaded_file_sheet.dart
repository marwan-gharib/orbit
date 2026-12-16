import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_button.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_download/document_download_cubit.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_download/document_download_state.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_download/document_file_problem.dart';

/// Bottom sheet shown when a download finishes: confirms the file is saved
/// and offers to open or share it. A failed open or share shows its reason
/// inside the sheet. It reads the [DocumentDownloadCubit] above it.
class DownloadedFileSheet extends StatelessWidget {
  const DownloadedFileSheet({super.key});

  static const double _tileSize = 56;
  static const double _iconSize = 30;

  static String _problemText(DocumentFileProblem problem, Translations t) {
    final l = t.hr.documents.fileProblem;
    return switch (problem) {
      DocumentFileProblem.noAppToOpen => l.noAppToOpen,
      DocumentFileProblem.fileNotFound => l.fileNotFound,
      DocumentFileProblem.permissionDenied => l.permissionDenied,
      DocumentFileProblem.openFailed => l.openFailed,
      DocumentFileProblem.shareUnavailable => l.shareUnavailable,
    };
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.documents.saved;
    final colors = context.colors;
    final textStyles = context.textStyles;
    final cubit = context.read<DocumentDownloadCubit>();
    final tile = Responsive.adapt(_tileSize);

    return BlocBuilder<DocumentDownloadCubit, DocumentDownloadState>(
      builder: (context, state) {
        if (state is! DocumentDownloadSuccess) return const SizedBox.shrink();
        final problem = state.problem;

        return SingleChildScrollView(
          padding: AppSpacing.page,
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: tile,
                    height: tile,
                    decoration: BoxDecoration(
                      color: colors.successContainer,
                      borderRadius: AppRadius.borderXl,
                    ),
                    child: Icon(
                      Icons.check_rounded,
                      color: colors.onSuccessContainer,
                      size: Responsive.adapt(_iconSize),
                    ),
                  ),
                ),
                SizedBox(height: AppSpacing.md),
                Text(
                  l.title,
                  style: textStyles.titleLarge,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: AppSpacing.xs),
                Text(
                  l.body(name: state.file.fileName),
                  style: textStyles.bodyMedium.copyWith(
                    color: colors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                AnimatedVisibility(
                  visible: problem != null,
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(top: AppSpacing.sm),
                    child: Text(
                      problem == null ? '' : _problemText(problem, t),
                      style: textStyles.bodyMedium.copyWith(
                        color: colors.error,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                SizedBox(height: AppSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: AppButton.filled(
                        label: l.open,
                        icon: const Icon(Icons.open_in_new_rounded),
                        onPressed: cubit.openFile,
                      ),
                    ),
                    SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: AppButton.outlined(
                        label: l.share,
                        icon: const Icon(Icons.ios_share_rounded),
                        onPressed: cubit.shareFile,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppSpacing.xs),
                AppButton.text(label: l.done, onPressed: () => context.pop()),
              ],
            ),
          ),
        );
      },
    );
  }
}
