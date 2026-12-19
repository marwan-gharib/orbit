import 'package:orbit/core/responsive/responsive.dart';

/// Sizes of the HR shell (RESP-2: every value goes through [Responsive]).
abstract final class HrShellLayout {
  static double get maxContentWidth => Responsive.width(720);

  /// Keeps the last card clear of the floating navigation bar.
  static double get listBottomPadding => Responsive.adapt(96);
}
