import 'package:orbit/features/hr_applicants/domain/params/applicants_filter.dart';

/// One page request: the active filter plus the page.
final class GetApplicantsParams {
  const GetApplicantsParams({
    required this.filter,
    required this.page,
    required this.pageSize,
  });

  final ApplicantsFilter filter;
  final int page;
  final int pageSize;
}
