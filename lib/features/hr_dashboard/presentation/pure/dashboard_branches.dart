import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_bucket_entity.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/filters/hr_dashboard_filter_sheet.dart';

/// The branches the dashboard can be narrowed to, taken from the branch
/// breakdown of an unfiltered overview. Buckets without a numeric key
/// cannot be sent back as a filter and are left out.
List<DashboardBranchOption> branchOptions(
  List<DashboardBucketEntity> buckets,
) => [
  for (final bucket in buckets)
    if (int.tryParse(bucket.key ?? '') case final id?)
      (id: id, label: bucket.label),
];

/// True when [overview] covers every branch, so its branch breakdown lists
/// all of them.
bool coversAllBranches(int? branchId) => branchId == null;
