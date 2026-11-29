import 'package:orbit/features/hr_employment_contracts/domain/params/contracts_filter.dart';

/// One page request for the Contracts list: the active filter plus the page.
final class GetContractsParams {
  const GetContractsParams({
    required this.filter,
    required this.page,
    required this.pageSize,
  });

  final ContractsFilter filter;
  final int page;
  final int pageSize;
}
