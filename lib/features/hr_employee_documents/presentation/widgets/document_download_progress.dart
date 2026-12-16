import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_download/document_download_cubit.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_download/document_download_state.dart';

/// Progress bar that slides open under a document while that document is
/// downloading (indeterminate until the file size is known) and collapses
/// away otherwise, so the row has its normal height when idle.
class DocumentDownloadProgress extends StatelessWidget {
  const DocumentDownloadProgress({required this.documentId, super.key});

  final int documentId;

  static const double barHeight = 6;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DocumentDownloadCubit, DocumentDownloadState>(
      builder: (context, state) {
        final active =
            state is DocumentDownloadLoading && state.documentId == documentId;
        return AnimatedVisibility(
          visible: active,
          child: Padding(
            padding: EdgeInsetsDirectional.only(top: AppSpacing.sm),
            child: ExcludeSemantics(
              child: AnimatedProgressBar(
                progress: state is DocumentDownloadLoading
                    ? state.progress
                    : null,
                height: Responsive.adapt(barHeight),
              ),
            ),
          ),
        );
      },
    );
  }
}
