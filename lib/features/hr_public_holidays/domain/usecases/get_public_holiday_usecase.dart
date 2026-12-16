import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_public_holidays/domain/entities/public_holiday_entity.dart';
import 'package:orbit/features/hr_public_holidays/domain/repositories/public_holidays_repository.dart';

class GetPublicHolidayUseCase {
  const GetPublicHolidayUseCase(this._repository);

  final PublicHolidaysRepository _repository;

  Future<ApiResult<PublicHolidayEntity>> call(int publicHolidayId) =>
      _repository.getPublicHoliday(publicHolidayId);
}
