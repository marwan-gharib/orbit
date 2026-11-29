import 'package:orbit/core/utils/api_result.dart';

/// Resolves employee ids to display names for features whose payloads carry
/// only an `employee_id` (attendance, employee skills).
///
/// Implemented by the employees feature and registered in its DI module, so a
/// consuming feature never reaches into another feature (ARCH-1). Only names
/// are kept — never phone numbers, national ids or any other profile field.
abstract interface class EmployeeNameProvider {
  /// Full names for [employeeIds]. Cached names are reused, missing ones are
  /// fetched with a bound on concurrent lookups, and concurrent requests for
  /// the same id share one call. The map holds only the ids that could be
  /// resolved; a failure is returned only when none of the ids could be, and a
  /// failed lookup is never cached.
  Future<ApiResult<Map<int, String>>> resolve(Iterable<int> employeeIds);

  /// The cached name of [employeeId], or `null` when it is not cached.
  String? cachedName(int employeeId);

  /// Forgets one employee (for example after a rename).
  void invalidate(int employeeId);

  /// Forgets every name. The implementation also does this by itself whenever
  /// the session changes (logout, expiry, a new sign-in).
  void clear();
}
