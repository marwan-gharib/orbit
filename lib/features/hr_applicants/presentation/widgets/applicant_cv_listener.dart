import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/extensions/context_extensions.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/services/file_opener_service.dart';
import 'package:orbit/features/hr_applicants/presentation/cubits/cv_download/cv_download_cubit.dart';
import 'package:orbit/features/hr_applicants/presentation/cubits/cv_download/cv_download_state.dart';

/// Reacts to the end of a CV download for the screen below it: a failure
/// shows a snackbar, a success opens the file with the app the system picks,
/// and a problem opening it shows a snackbar. The cubit returns to idle once
/// each step is handled.
class ApplicantCvListener extends StatelessWidget {
  const ApplicantCvListener({required this.child, super.key});

  final Widget child;

  String? _openProblem(FileOpenOutcome outcome, Translations t) {
    final l = t.hr.applicants.cv;
    return switch (outcome) {
      FileOpenOutcome.opened => null,
      FileOpenOutcome.noAppToOpen => l.noApp,
      FileOpenOutcome.fileNotFound => l.notFound,
      FileOpenOutcome.permissionDenied => l.permission,
      FileOpenOutcome.failed => l.openFailed,
    };
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CvDownloadCubit, CvDownloadState>(
      listenWhen: (previous, current) =>
          current is CvDownloadError ||
          (current is CvDownloadSuccess && previous is! CvDownloadSuccess) ||
          (current is CvDownloadSuccess && current.openOutcome != null),
      listener: (context, state) {
        final cubit = context.read<CvDownloadCubit>();
        switch (state) {
          case CvDownloadError(:final failure):
            AppSnackbar.show(
              context,
              message: context.failureText(failure),
              type: AppSnackbarType.error,
            );
            cubit.reset();
          case CvDownloadSuccess(:final openOutcome):
            if (openOutcome == null) {
              cubit.openFile();
              return;
            }
            final problem = _openProblem(openOutcome, context.t);
            if (problem != null) {
              AppSnackbar.show(
                context,
                message: problem,
                type: AppSnackbarType.error,
              );
            }
            cubit.reset();
          case CvDownloadInitial():
          case CvDownloadLoading():
            break;
        }
      },
      child: child,
    );
  }
}
