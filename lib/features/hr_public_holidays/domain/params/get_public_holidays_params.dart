import 'package:orbit/features/hr_public_holidays/domain/params/public_holidays_filter.dart';

/// One page request: the active filter plus the page.
final class GetPublicHolidaysParams {
  const GetPublicHolidaysParams({
    required this.filter,
    required this.page,
    required this.pageSize,
  });

  final PublicHolidaysFilter filter;
  final int page;
  final int pageSize;
}
