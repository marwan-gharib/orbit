import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_button.dart';
import 'package:orbit/features/hr_applicants/presentation/cubits/cv_download/cv_download_cubit.dart';
import 'package:orbit/features/hr_applicants/presentation/cubits/cv_download/cv_download_state.dart';

/// The "Download CV" button of an applicant, with the progress and a cancel
/// button while the file downloads. Shown in the applicant's bottom sheet,
/// which lives outside the list's providers, so the cubit is passed in.
class ApplicantCvAction extends StatelessWidget {
  const ApplicantCvAction({
    required this.applicantId,
    required this.hasCv,
    super.key,
  });

  final int applicantId;
  final bool hasCv;

  @override
  Widget build(BuildContext context) {
    final l = context.t.hr.applicants.cv;
    final colors = context.colors;
    final textStyles = context.textStyles;

    if (!hasCv) {
      return Row(
        children: [
          Icon(Icons.description_outlined, color: colors.textSecondary),
          SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              l.none,
              style: textStyles.bodyMedium.copyWith(
                color: colors.textSecondary,
              ),
            ),
          ),
        ],
      );
    }

    return BlocBuilder<CvDownloadCubit, CvDownloadState>(
      builder: (context, state) {
        final cubit = context.read<CvDownloadCubit>();
        final current = state;
        final loading =
            current is CvDownloadLoading && current.applicantId == applicantId;
        final busyElsewhere = current is CvDownloadLoading && !loading;

        return AppAnimatedSwitcher(
          child: loading
              ? Column(
                  key: const ValueKey<int>(0),
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AnimatedProgressBar(progress: current.progress),
                    SizedBox(height: AppSpacing.sm),
                    AppButton.outlined(
                      label: l.cancel,
                      onPressed: cubit.cancel,
                    ),
                  ],
                )
              : AppButton.filled(
                  key: const ValueKey<int>(1),
                  label: l.download,
                  icon: const Icon(Icons.download_rounded),
                  onPressed: busyElsewhere
                      ? null
                      : () => cubit.download(applicantId),
                ),
        );
      },
    );
  }
}
