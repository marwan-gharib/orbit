import 'package:orbit/features/hr_payrolls/domain/params/payrolls_filter.dart';

/// One page request: the active filter plus the page.
final class GetPayrollsParams {
  const GetPayrollsParams({
    required this.filter,
    required this.page,
    required this.pageSize,
  });

  final PayrollsFilter filter;
  final int page;
  final int pageSize;
}
