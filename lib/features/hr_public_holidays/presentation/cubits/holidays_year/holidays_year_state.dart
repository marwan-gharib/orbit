import 'package:equatable/equatable.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/features/hr_public_holidays/domain/entities/public_holiday_entity.dart';

sealed class HolidaysYearState extends Equatable {
  const HolidaysYearState();

  @override
  List<Object?> get props => const [];
}

final class HolidaysYearInitial extends HolidaysYearState {
  const HolidaysYearInitial();
}

final class HolidaysYearLoading extends HolidaysYearState {
  const HolidaysYearLoading();
}

final class HolidaysYearSuccess extends HolidaysYearState {
  const HolidaysYearSuccess(this.holidays);

  final List<PublicHolidayEntity> holidays;

  @override
  List<Object?> get props => [holidays];
}

final class HolidaysYearEmpty extends HolidaysYearState {
  const HolidaysYearEmpty();
}

final class HolidaysYearError extends HolidaysYearState {
  const HolidaysYearError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
