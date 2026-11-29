import 'package:orbit/core/router/route_paths.dart';

/// Builds HR navigation targets so features link to each other through the
/// router (never by importing each other) and share one definition of the
/// path and query parameter names.
abstract final class HrRouteLocations {
  /// Query parameter of the skills list: only skills of this category.
  static const String categoryIdParam = 'categoryId';

  /// Query parameter of the skills list: the category's display name, shown
  /// on the filter chip.
  static const String categoryNameParam = 'categoryName';

  /// Path parameter of the employee details route.
  static const String idParam = 'id';

  static String employeeDetails(int employeeId) =>
      RoutePaths.hrEmployeeDetails.replaceFirst(':$idParam', '$employeeId');

  static String skills({int? categoryId, String? categoryName}) => Uri(
    path: RoutePaths.hrSkills,
    queryParameters: {
      if (categoryId != null) categoryIdParam: '$categoryId',
      if (categoryName != null && categoryName.isNotEmpty)
        categoryNameParam: categoryName,
    },
  ).toString();
}
