import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/paged_list_bloc.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_applicants/domain/entities/applicant_entity.dart';
import 'package:orbit/features/hr_applicants/domain/params/applicants_filter.dart';
import 'package:orbit/features/hr_applicants/domain/params/get_applicants_params.dart';
import 'package:orbit/features/hr_applicants/domain/usecases/get_applicants_usecase.dart';

/// Paginated list with search-as-you-type, so it is a Bloc
/// (STATE-1: the search is debounced).
final class ApplicantListBloc
    extends PagedListBloc<ApplicantEntity, ApplicantsFilter> {
  ApplicantListBloc(this._getApplicants)
    : super(
        initialFilter: const ApplicantsFilter(),
        pageSize: AppConsts.hrListPageSize,
        searchDebounce: AppConsts.hrSearchDebounce,
      );

  final GetApplicantsUseCase _getApplicants;

  @override
  Future<ApiResult<PagedResult<ApplicantEntity>>> fetchPage({
    required ApplicantsFilter filter,
    required int page,
    required int pageSize,
  }) => _getApplicants(
    GetApplicantsParams(filter: filter, page: page, pageSize: pageSize),
  );

  @override
  ApplicantsFilter withSearch(ApplicantsFilter filter, String query) =>
      filter.withSearch(query);
}
