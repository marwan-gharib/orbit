import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_public_holidays/domain/entities/public_holiday_entity.dart';

/// Wire shape of one public holiday (read-only, so no `toJson`).
final class PublicHolidayModel {
  const PublicHolidayModel({
    required this.id,
    required this.name,
    required this.date,
    required this.isRecurring,
    this.occursOn,
  });

  final int id;
  final String name;
  final DateTime date;
  final bool isRecurring;
  final DateTime? occursOn;

  factory PublicHolidayModel.fromJson(Map<String, dynamic> json) =>
      PublicHolidayModel(
        id: JsonReader.requiredInt(json, HrOrgApiKeys.holidayIdKey),
        name: JsonReader.requiredString(json, ApiKeys.nameKey),
        date: JsonReader.requiredDate(json, HrOrgApiKeys.dateKey),
        isRecurring: JsonReader.requiredBool(json, HrOrgApiKeys.isRecurringKey),
        occursOn: JsonReader.optionalDate(json, HrOrgApiKeys.occursOnKey),
      );

  PublicHolidayEntity toEntity() => PublicHolidayEntity(
    id: id,
    name: name,
    date: date,
    isRecurring: isRecurring,
    occursOn: occursOn,
  );
}
