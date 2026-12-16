import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_leave/data/datasources/remote/leave_lookups_remote_data_source.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_balance_entity.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_preview_entity.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_type_entity.dart';
import 'package:orbit/features/hr_leave/domain/params/leave_balances_params.dart';
import 'package:orbit/features/hr_leave/domain/params/leave_preview_params.dart';
import 'package:orbit/features/hr_leave/domain/repositories/leave_lookups_repository.dart';

class LeaveLookupsRepositoryImpl implements LeaveLookupsRepository {
  const LeaveLookupsRepositoryImpl(this._remote);

  final LeaveLookupsRemoteDataSource _remote;

  @override
  Future<ApiResult<List<LeaveTypeEntity>>> getTypes(
    bool includeInactive,
  ) async {
    try {
      final models = await _remote.getTypes(includeInactive: includeInactive);
      return Success([for (final model in models) model.toEntity()]);
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }

  @override
  Future<ApiResult<List<LeaveBalanceEntity>>> getBalances(
    LeaveBalancesParams params,
  ) async {
    try {
      final models = await _remote.getBalances(params);
      return Success([for (final model in models) model.toEntity()]);
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }

  @override
  Future<ApiResult<LeavePreviewEntity>> preview(
    LeavePreviewParams params,
  ) async {
    try {
      final model = await _remote.preview(params);
      return Success(model.toEntity());
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
