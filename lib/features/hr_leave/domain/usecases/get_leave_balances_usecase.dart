import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_balance_entity.dart';
import 'package:orbit/features/hr_leave/domain/params/leave_balances_params.dart';
import 'package:orbit/features/hr_leave/domain/repositories/leave_lookups_repository.dart';

class GetLeaveBalancesUseCase {
  const GetLeaveBalancesUseCase(this._repository);

  final LeaveLookupsRepository _repository;

  Future<ApiResult<List<LeaveBalanceEntity>>> call(
    LeaveBalancesParams params,
  ) => _repository.getBalances(params);
}
