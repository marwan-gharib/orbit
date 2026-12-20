import 'package:orbit/core/widgets/status_badge.dart';

/// What the public holidays screens show: display-ready text only.
final class PublicHolidayViewModel {
  const PublicHolidayViewModel({
    required this.id,
    required this.name,
    required this.dateLabel,
    required this.occursLabel,
    required this.recurringLabel,
    required this.recurringTone,
  });

  final int id;
  final String name;
  final String dateLabel;
  final String occursLabel;
  final String recurringLabel;
  final AppStatus recurringTone;
}
