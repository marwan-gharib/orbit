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
import 'package:orbit/features/hr_employment_contracts/domain/entities/contract_entity.dart';
import 'package:orbit/features/hr_employment_contracts/domain/params/contracts_filter.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/blocs/contract_list/contract_list_bloc.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/mappers/contract_active_filters.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/mappers/contract_view_mapper.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/widgets/contract_card.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/widgets/contract_card_skeleton.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/widgets/contract_filter_sheet.dart';

/// Employment contracts: search as you type, filters, removable chips and the
/// paginated list. Tapping a contract opens it.
class ContractListScreen extends StatelessWidget {
  const ContractListScreen({this.employeeName, super.key});

  /// Display name for the chip of the employee the route scoped the list to.
  final String? employeeName;

  Future<void> _openFilters(BuildContext context, ContractListBloc bloc) async {
    final result = await AppBottomSheet.show<ContractsFilter>(
      context: context,
      isScrollControlled: true,
      builder: (_) => ContractFilterSheet(filter: bloc.filter),
    );
    if (result != null) {
      bloc.add(PagedListFilterChanged<ContractsFilter>(result));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.contracts;
    final bloc = context.read<ContractListBloc>();

    void change(ContractsFilter filter) =>
        bloc.add(PagedListFilterChanged<ContractsFilter>(filter));

    return BlocBuilder<ContractListBloc, PagedListState<ContractEntity>>(
      builder: (context, state) {
        final filter = bloc.filter;
        final isFiltered = filter != const ContractsFilter();
        void clearAll() => change(const ContractsFilter());

        return ListScreenLayout(
          title: l.title,
          header: ListSearchFilterBar(
            searchValue: filter.search,
            searchHint: l.searchLabel,
            clearSearchTooltip: t.hr.common.searchClear,
            submitOnly: false,
            onSearch: (text) => bloc.add(PagedListSearchChanged(text)),
            filterCount: ContractActiveFilters.sheetCount(filter),
            filterTooltip: t.hr.common.filtersButton,
            onOpenFilters: () => _openFilters(context, bloc),
          ),
          activeFilters: ActiveFilterChips(
            filters: ContractActiveFilters.of(filter, t, employeeName, change),
            clearAllLabel: t.hr.common.clearAll,
            removeTooltip: t.hr.common.removeFilter,
            onClearAll: clearAll,
          ),
          list: PagedListView<ContractEntity>(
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
            emptyIcon: Icons.description_outlined,
            retryLabel: t.hr.common.retry,
            loadingLabel: t.hr.common.loading,
            onRefresh: bloc.refreshAndWait,
            onLoadMore: () => bloc.add(const PagedListLoadMoreRequested()),
            onRetry: () => bloc.add(const PagedListRefreshRequested()),
            summaryBuilder: (success) =>
                l.summary(n: success.totalItems ?? success.items.length),
            skeletonItemBuilder: (_) => const ContractCardSkeleton(),
            itemBuilder: (context, contract, _) => ContractCard(
              contract: ContractViewMapper.map(contract, t),
              onTap: () =>
                  context.push(HrRouteLocations.contractDetails(contract.id)),
            ),
          ),
        );
      },
    );
  }
}
