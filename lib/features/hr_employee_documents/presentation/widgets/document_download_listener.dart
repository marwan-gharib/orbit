import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/extensions/context_extensions.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_download/document_download_cubit.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_download/document_download_state.dart';
import 'package:orbit/features/hr_employee_documents/presentation/widgets/downloaded_file_sheet.dart';

/// Reacts to the end of a download for the screen below it: a failure shows
/// a snackbar, a success opens [DownloadedFileSheet] (and returns the cubit
/// to idle once the sheet is closed).
class DocumentDownloadListener extends StatelessWidget {
  const DocumentDownloadListener({required this.child, super.key});

  final Widget child;

  Future<void> _showSaved(BuildContext context) async {
    final cubit = context.read<DocumentDownloadCubit>();
    await AppBottomSheet.show<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) =>
          BlocProvider.value(value: cubit, child: const DownloadedFileSheet()),
    );
    cubit.reset();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DocumentDownloadCubit, DocumentDownloadState>(
      listenWhen: (previous, current) =>
          previous is DocumentDownloadLoading &&
          (current is DocumentDownloadSuccess ||
              current is DocumentDownloadError),
      listener: (context, state) {
        switch (state) {
          case DocumentDownloadSuccess():
            _showSaved(context);
          case DocumentDownloadError(:final failure):
            AppSnackbar.show(
              context,
              message: context.failureText(failure),
              type: AppSnackbarType.error,
            );
          case DocumentDownloadInitial():
          case DocumentDownloadLoading():
            break;
        }
      },
      child: child,
    );
  }
}
