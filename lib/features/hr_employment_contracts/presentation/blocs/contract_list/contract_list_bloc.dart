import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/paged_list_bloc.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_employment_contracts/domain/entities/contract_entity.dart';
import 'package:orbit/features/hr_employment_contracts/domain/params/contracts_filter.dart';
import 'package:orbit/features/hr_employment_contracts/domain/params/get_contracts_params.dart';
import 'package:orbit/features/hr_employment_contracts/domain/usecases/get_contracts_usecase.dart';

/// Paginated contracts list with search-as-you-type, so it is a
/// Bloc (STATE-1: the search is debounced). Paging, filtering, search and
/// refresh live in the base class.
final class ContractListBloc
    extends PagedListBloc<ContractEntity, ContractsFilter> {
  ContractListBloc(this._getContracts)
    : super(
        initialFilter: const ContractsFilter(),
        pageSize: AppConsts.hrListPageSize,
        searchDebounce: AppConsts.hrSearchDebounce,
      );

  final GetContractsUseCase _getContracts;

  @override
  Future<ApiResult<PagedResult<ContractEntity>>> fetchPage({
    required ContractsFilter filter,
    required int page,
    required int pageSize,
  }) => _getContracts(
    GetContractsParams(filter: filter, page: page, pageSize: pageSize),
  );

  @override
  ContractsFilter withSearch(ContractsFilter filter, String query) =>
      filter.withSearch(query);
}
