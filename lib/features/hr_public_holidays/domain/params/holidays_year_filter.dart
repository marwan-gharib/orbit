import 'package:equatable/equatable.dart';

/// The calendar year to list, with the filters the year view accepts.
final class HolidaysYearFilter extends Equatable {
  const HolidaysYearFilter({required this.year, this.isRecurring, this.search});

  final int year;
  final bool? isRecurring;
  final String? search;

  @override
  List<Object?> get props => [year, isRecurring, search];
}
