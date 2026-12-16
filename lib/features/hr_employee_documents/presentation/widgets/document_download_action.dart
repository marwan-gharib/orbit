import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/widgets/app_button.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_download/document_download_cubit.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_download/document_download_state.dart';
import 'package:orbit/features/hr_employee_documents/presentation/widgets/document_download_progress.dart';

/// The download call to action of the details screen: a full-width
/// "Download" button that becomes "Cancel download" while this document
/// downloads, with the progress bar below. It is disabled while another
/// document downloads.
///
/// Keep the button height in step with `DocumentDetailsSkeleton`.
class DocumentDownloadAction extends StatelessWidget {
  const DocumentDownloadAction({
    required this.documentId,
    required this.documentName,
    super.key,
  });

  final int documentId;
  final String documentName;

  static const double buttonHeight = 52;

  @override
  Widget build(BuildContext context) {
    final l = context.t.hr.documents;
    final cubit = context.read<DocumentDownloadCubit>();
    final size = Size.fromHeight(Responsive.height(buttonHeight));

    return BlocBuilder<DocumentDownloadCubit, DocumentDownloadState>(
      builder: (context, state) {
        final busy = state is DocumentDownloadLoading;
        final isThisOne =
            state is DocumentDownloadLoading && state.documentId == documentId;

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppAnimatedSwitcher(
              child: isThisOne
                  ? AppButton.outlined(
                      key: const ValueKey<bool>(true),
                      label: l.cancelDownload,
                      icon: const Icon(Icons.close_rounded),
                      minimumSize: size,
                      onPressed: cubit.cancel,
                    )
                  : AppButton.filled(
                      key: const ValueKey<bool>(false),
                      label: l.download,
                      icon: const Icon(Icons.download_rounded),
                      minimumSize: size,
                      onPressed: busy
                          ? null
                          : () => cubit.download(
                              documentId: documentId,
                              documentName: documentName,
                            ),
                    ),
            ),
            DocumentDownloadProgress(documentId: documentId),
          ],
        );
      },
    );
  }
}
