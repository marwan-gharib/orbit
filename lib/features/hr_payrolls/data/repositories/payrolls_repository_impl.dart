import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/errors/exceptions.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_payrolls/data/datasources/remote/payrolls_remote_data_source.dart';
import 'package:orbit/features/hr_payrolls/domain/entities/payroll_entity.dart';
import 'package:orbit/features/hr_payrolls/domain/params/get_payrolls_params.dart';
import 'package:orbit/features/hr_payrolls/domain/params/payrolls_filter.dart';
import 'package:orbit/features/hr_payrolls/domain/repositories/payrolls_repository.dart';

class PayrollsRepositoryImpl implements PayrollsRepository {
  const PayrollsRepositoryImpl(this._remote);

  final PayrollsRemoteDataSource _remote;

  @override
  Future<ApiResult<PagedResult<PayrollEntity>>> getPayrolls(
    GetPayrollsParams params,
  ) async {
    try {
      final page = await _remote.getPayrolls(params);
      return Success(page.mapItems((model) => model.toEntity()));
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }

  /// The endpoint has no single-item response, so this is the list filtered
  /// by id; no match is a not-found failure.
  @override
  Future<ApiResult<PayrollEntity>> getPayroll(int payrollId) async {
    try {
      final page = await _remote.getPayrolls(
        GetPayrollsParams(
          filter: PayrollsFilter(payrollId: payrollId),
          page: AppConsts.firstPage,
          pageSize: AppConsts.singleItemPageSize,
        ),
      );
      final match = page.items.firstOrNull;
      if (match == null) throw const NotFoundException();
      return Success(match.toEntity());
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
