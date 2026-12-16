import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_balance_entity.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_preview_entity.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_type_entity.dart';
import 'package:orbit/features/hr_leave/domain/params/leave_balances_params.dart';
import 'package:orbit/features/hr_leave/domain/params/leave_preview_params.dart';

abstract interface class LeaveLookupsRepository {
  Future<ApiResult<List<LeaveTypeEntity>>> getTypes(bool includeInactive);

  Future<ApiResult<List<LeaveBalanceEntity>>> getBalances(
    LeaveBalancesParams params,
  );

  Future<ApiResult<LeavePreviewEntity>> preview(LeavePreviewParams params);
}
