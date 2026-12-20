import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_public_holidays/domain/entities/public_holiday_entity.dart';
import 'package:orbit/features/hr_public_holidays/presentation/view_models/public_holiday_view_model.dart';

/// Turns a [PublicHolidayEntity] into the [PublicHolidayViewModel] shown.
abstract final class PublicHolidayViewMapper {
  static PublicHolidayViewModel map(PublicHolidayEntity e, Translations t) {
    final l = t.hr.publicHolidays;
    return PublicHolidayViewModel(
      id: e.id,
      name: e.name,
      dateLabel: Formatters.crmDate(e.date),
      occursLabel: e.occursOn == null
          ? l.sameDate
          : Formatters.crmDate(e.occursOn!),
      recurringLabel: e.isRecurring ? l.type.recurring : l.type.oneOff,
      recurringTone: e.isRecurring ? AppStatus.info : AppStatus.neutral,
    );
  }
}
