import 'package:equatable/equatable.dart';

/// A public holiday. [occursOn] is set only by the year view, where a
/// recurring holiday is moved into the requested year.
final class PublicHolidayEntity extends Equatable {
  const PublicHolidayEntity({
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

  @override
  List<Object?> get props => [id, name, date, isRecurring, occursOn];
}
