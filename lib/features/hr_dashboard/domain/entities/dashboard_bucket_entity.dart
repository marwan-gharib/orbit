import 'package:equatable/equatable.dart';

final class DashboardBucketEntity extends Equatable {
  const DashboardBucketEntity({
    this.key,
    required this.label,
    required this.count,
  });

  final String? key;
  final String label;
  final int count;

  @override
  List<Object?> get props => [key, label, count];
}
