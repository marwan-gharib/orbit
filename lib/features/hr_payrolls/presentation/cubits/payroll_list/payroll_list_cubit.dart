import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/paged_list_cubit.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_payrolls/domain/entities/payroll_entity.dart';
import 'package:orbit/features/hr_payrolls/domain/params/get_payrolls_params.dart';
import 'package:orbit/features/hr_payrolls/domain/params/payrolls_filter.dart';
import 'package:orbit/features/hr_payrolls/domain/usecases/get_payrolls_usecase.dart';

/// Paginated list with filters only, so a Cubit is enough
/// (STATE-1).
final class PayrollListCubit
    extends PagedListCubit<PayrollEntity, PayrollsFilter> {
  PayrollListCubit(this._getPayrolls)
    : super(
        initialFilter: const PayrollsFilter(),
        pageSize: AppConsts.hrListPageSize,
      );

  final GetPayrollsUseCase _getPayrolls;

  @override
  Future<ApiResult<PagedResult<PayrollEntity>>> fetchPage({
    required PayrollsFilter filter,
    required int page,
    required int pageSize,
  }) => _getPayrolls(
    GetPayrollsParams(filter: filter, page: page, pageSize: pageSize),
  );
}
