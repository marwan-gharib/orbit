import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/paging/paged_list_event.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/widgets/lists/active_filter_chips.dart';
import 'package:orbit/core/widgets/lists/list_screen_layout.dart';
import 'package:orbit/core/widgets/lists/list_search_filter_bar.dart';
import 'package:orbit/core/widgets/lists/paged_list_view.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/document_entity.dart';
import 'package:orbit/features/hr_employee_documents/domain/params/documents_filter.dart';
import 'package:orbit/features/hr_employee_documents/presentation/blocs/document_list/document_list_bloc.dart';
import 'package:orbit/features/hr_employee_documents/presentation/mappers/document_active_filters.dart';
import 'package:orbit/features/hr_employee_documents/presentation/mappers/document_view_mapper.dart';
import 'package:orbit/features/hr_employee_documents/presentation/widgets/document_card.dart';
import 'package:orbit/features/hr_employee_documents/presentation/widgets/document_card_skeleton.dart';
import 'package:orbit/features/hr_employee_documents/presentation/widgets/document_download_listener.dart';
import 'package:orbit/features/hr_employee_documents/presentation/widgets/document_filter_sheet.dart';

/// Employee documents: search as you type, filters, removable chips, the
/// paginated list and per-document download. Needs a [DocumentListBloc] and a
/// `DocumentDownloadCubit` above it.
class DocumentListScreen extends StatelessWidget {
  const DocumentListScreen({this.employeeName, super.key});

  /// Display name for the chip of the employee the route scoped the list to.
  final String? employeeName;

  Future<void> _openFilters(BuildContext context, DocumentListBloc bloc) async {
    final result = await AppBottomSheet.show<DocumentsFilter>(
      context: context,
      isScrollControlled: true,
      builder: (_) => DocumentFilterSheet(filter: bloc.filter),
    );
    if (result != null) {
      bloc.add(PagedListFilterChanged<DocumentsFilter>(result));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.documents;
    final bloc = context.read<DocumentListBloc>();

    void change(DocumentsFilter filter) =>
        bloc.add(PagedListFilterChanged<DocumentsFilter>(filter));

    return DocumentDownloadListener(
      child: BlocBuilder<DocumentListBloc, PagedListState<DocumentEntity>>(
        builder: (context, state) {
          final filter = bloc.filter;
          final isFiltered = filter != const DocumentsFilter();
          void clearAll() => change(const DocumentsFilter());

          return ListScreenLayout(
            title: l.title,
            header: ListSearchFilterBar(
              searchValue: filter.search,
              searchHint: l.searchLabel,
              clearSearchTooltip: t.hr.common.searchClear,
              submitOnly: false,
              onSearch: (text) => bloc.add(PagedListSearchChanged(text)),
              filterCount: DocumentActiveFilters.sheetCount(filter),
              filterTooltip: t.hr.common.filtersButton,
              onOpenFilters: () => _openFilters(context, bloc),
            ),
            activeFilters: ActiveFilterChips(
              filters: DocumentActiveFilters.of(
                filter,
                t,
                employeeName,
                change,
              ),
              clearAllLabel: t.hr.common.clearAll,
              removeTooltip: t.hr.common.removeFilter,
              onClearAll: clearAll,
            ),
            list: PagedListView<DocumentEntity>(
              state: state,
              isFiltered: isFiltered,
              clearFiltersLabel: t.hr.common.clearFilters,
              onClearFilters: clearAll,
              emptyTitle: isFiltered
                  ? t.hr.common.filteredEmptyTitle
                  : l.emptyTitle,
              emptyMessage: isFiltered
                  ? t.hr.common.filteredEmptyMessage
                  : l.emptyMessage,
              emptyIcon: Icons.folder_open_outlined,
              retryLabel: t.hr.common.retry,
              loadingLabel: t.hr.common.loading,
              onRefresh: bloc.refreshAndWait,
              onLoadMore: () => bloc.add(const PagedListLoadMoreRequested()),
              onRetry: () => bloc.add(const PagedListRefreshRequested()),
              summaryBuilder: (success) =>
                  l.summary(n: success.totalItems ?? success.items.length),
              skeletonItemBuilder: (_) => const DocumentCardSkeleton(),
              itemBuilder: (context, document, _) => DocumentCard(
                document: DocumentViewMapper.map(document, t),
                onTap: () =>
                    context.push(HrRouteLocations.documentDetails(document.id)),
              ),
            ),
          );
        },
      ),
    );
  }
}
