import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_public_holidays/domain/entities/public_holiday_entity.dart';
import 'package:orbit/features/hr_public_holidays/domain/params/get_public_holidays_params.dart';
import 'package:orbit/features/hr_public_holidays/domain/repositories/public_holidays_repository.dart';

class GetPublicHolidaysUseCase {
  const GetPublicHolidaysUseCase(this._repository);

  final PublicHolidaysRepository _repository;

  Future<ApiResult<PagedResult<PublicHolidayEntity>>> call(
    GetPublicHolidaysParams params,
  ) => _repository.getPublicHolidays(params);
}
