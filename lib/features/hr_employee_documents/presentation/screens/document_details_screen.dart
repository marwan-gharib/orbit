import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/extensions/context_extensions.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/widgets/error_state.dart';
import 'package:orbit/core/widgets/lists/details_screen_layout.dart';
import 'package:orbit/core/widgets/lists/scrollable_center.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_details/document_details_cubit.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_details/document_details_state.dart';
import 'package:orbit/features/hr_employee_documents/presentation/mappers/document_view_mapper.dart';
import 'package:orbit/features/hr_employee_documents/presentation/widgets/document_details_skeleton.dart';
import 'package:orbit/features/hr_employee_documents/presentation/widgets/document_details_view.dart';
import 'package:orbit/features/hr_employee_documents/presentation/widgets/document_download_listener.dart';

/// One document: loading skeleton, details with the download action, or an
/// error with retry. Needs a `DocumentDetailsCubit` and a
/// `DocumentDownloadCubit` above it.
class DocumentDetailsScreen extends StatelessWidget {
  const DocumentDetailsScreen({required this.documentId, super.key});

  final int documentId;

  @override
  Widget build(BuildContext context) {
    final t = context.t;

    return DocumentDownloadListener(
      child: DetailsScreenLayout(
        title: t.hr.documents.details.title,
        child: BlocBuilder<DocumentDetailsCubit, DocumentDetailsState>(
          builder: (context, state) => AppAnimatedSwitcher(
            child: switch (state) {
              DocumentDetailsLoading() => Semantics(
                key: const ValueKey<int>(0),
                liveRegion: true,
                label: t.hr.documents.details.loadingLabel,
                child: const ExcludeSemantics(child: DocumentDetailsSkeleton()),
              ),
              DocumentDetailsSuccess(:final document) => DocumentDetailsView(
                key: const ValueKey<int>(1),
                document: DocumentViewMapper.map(document, t),
                onOpenEmployee: () => context.push(
                  HrRouteLocations.employeeDetails(document.employeeId),
                ),
              ),
              DocumentDetailsError(:final failure) => ScrollableCenter(
                key: const ValueKey<int>(2),
                child: ErrorState(
                  message: context.failureText(failure),
                  retryAction: (
                    label: t.hr.common.retry,
                    onPressed: () =>
                        context.read<DocumentDetailsCubit>().load(documentId),
                  ),
                ),
              ),
            },
          ),
        ),
      ),
    );
  }
}
