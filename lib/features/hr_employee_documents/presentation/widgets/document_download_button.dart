import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_download/document_download_cubit.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_download/document_download_state.dart';

/// Icon button of a document row: starts the download, or cancels it while
/// this document is downloading. It is disabled while another document is
/// downloading (one download runs at a time).
class DocumentDownloadButton extends StatelessWidget {
  const DocumentDownloadButton({
    required this.documentId,
    required this.documentName,
    super.key,
  });

  final int documentId;
  final String documentName;

  @override
  Widget build(BuildContext context) {
    final l = context.t.hr.documents;
    final cubit = context.read<DocumentDownloadCubit>();

    return BlocBuilder<DocumentDownloadCubit, DocumentDownloadState>(
      builder: (context, state) {
        final busy = state is DocumentDownloadLoading;
        final isThisOne =
            state is DocumentDownloadLoading && state.documentId == documentId;

        return AppAnimatedSwitcher(
          child: isThisOne
              ? IconButton(
                  key: const ValueKey<bool>(true),
                  tooltip: l.cancelDownload,
                  onPressed: cubit.cancel,
                  icon: const Icon(Icons.close_rounded),
                )
              : IconButton(
                  key: const ValueKey<bool>(false),
                  tooltip: l.download,
                  onPressed: busy
                      ? null
                      : () => cubit.download(
                          documentId: documentId,
                          documentName: documentName,
                        ),
                  icon: const Icon(Icons.download_rounded),
                ),
        );
      },
    );
  }
}
