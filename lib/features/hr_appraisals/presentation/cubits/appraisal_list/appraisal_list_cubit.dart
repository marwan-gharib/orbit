import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/paged_list_cubit.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_appraisals/domain/entities/appraisal_entity.dart';
import 'package:orbit/features/hr_appraisals/domain/params/appraisals_filter.dart';
import 'package:orbit/features/hr_appraisals/domain/params/get_appraisals_params.dart';
import 'package:orbit/features/hr_appraisals/domain/usecases/get_appraisals_usecase.dart';

/// Paginated list with filters only, so a Cubit is enough
/// (STATE-1).
final class AppraisalListCubit
    extends PagedListCubit<AppraisalEntity, AppraisalsFilter> {
  AppraisalListCubit(this._getAppraisals)
    : super(
        initialFilter: const AppraisalsFilter(),
        pageSize: AppConsts.hrListPageSize,
      );

  final GetAppraisalsUseCase _getAppraisals;

  @override
  Future<ApiResult<PagedResult<AppraisalEntity>>> fetchPage({
    required AppraisalsFilter filter,
    required int page,
    required int pageSize,
  }) => _getAppraisals(
    GetAppraisalsParams(filter: filter, page: page, pageSize: pageSize),
  );
}
