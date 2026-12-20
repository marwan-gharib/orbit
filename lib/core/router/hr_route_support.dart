import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/router/hr_route_locations.dart';

/// Shared building blocks of the HR route tables.
abstract final class HrRouteSupport {
  /// An HR route with the shared horizontal page transition.
  static RouteBase route(
    String path,
    String name,
    Widget Function(GoRouterState state) builder,
  ) => AppRoute.create(
    path: path,
    name: name,
    transition: AppPageTransition.sharedAxisHorizontal,
    builder: (_, state) => builder(state),
  );

  static int? intOf(String? value) => int.tryParse(value ?? '');

  /// The `:id` path parameter, or null when it is not a number.
  static int? pathId(GoRouterState state) =>
      intOf(state.pathParameters[HrRouteLocations.idParam]);
}

/// The employee a link scoped a list to: the id filters, the name only
/// labels the filter chip.
final class HrEmployeeScope {
  const HrEmployeeScope(this.id, this.name);

  factory HrEmployeeScope.of(GoRouterState state) {
    final query = state.uri.queryParameters;
    return HrEmployeeScope(
      HrRouteSupport.intOf(query[HrRouteLocations.employeeIdParam]),
      query[HrRouteLocations.employeeNameParam],
    );
  }

  final int? id;
  final String? name;
}
