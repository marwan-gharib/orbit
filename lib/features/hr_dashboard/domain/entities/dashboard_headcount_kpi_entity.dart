import 'package:equatable/equatable.dart';

final class DashboardHeadcountKpiEntity extends Equatable {
  const DashboardHeadcountKpiEntity({
    required this.value,
    this.deltaMonth,
    required this.series,
  });

  final int value;
  final num? deltaMonth;
  final List<num> series;

  @override
  List<Object?> get props => [value, deltaMonth, series];
}
