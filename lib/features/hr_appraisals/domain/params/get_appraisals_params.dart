import 'package:orbit/features/hr_appraisals/domain/params/appraisals_filter.dart';

/// One page request: the active filter plus the page.
final class GetAppraisalsParams {
  const GetAppraisalsParams({
    required this.filter,
    required this.page,
    required this.pageSize,
  });

  final AppraisalsFilter filter;
  final int page;
  final int pageSize;
}
