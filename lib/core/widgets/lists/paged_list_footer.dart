import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/core/extensions/context_extensions.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/lists/inline_error_banner.dart';

/// The end of a paginated list, in one of four modes:
///
/// - the next page failed: the error and a retry button; the items above stay
///   exactly as they were;
/// - the next page is loading: [loadingPlaceholder] with a shimmer;
/// - there is more and it has not been requested yet: the same placeholder,
///   and the first time it is built it asks for the next page, so scrolling
///   to the end (or a list too short to scroll) loads more;
/// - the list ended: a small gap.
///
/// Give it `key: ValueKey(nextPage)` so each new page gets a fresh request.
class PagedListFooter extends StatelessWidget {
  const PagedListFooter({
    required this.hasMore,
    required this.isLoadingMore,
    required this.failure,
    required this.onLoadMore,
    required this.retryLabel,
    required this.loadingPlaceholder,
    super.key,
  });

  final bool hasMore;
  final bool isLoadingMore;
  final Failure? failure;
  final VoidCallback onLoadMore;
  final String retryLabel;

  /// One skeleton row shaped like a list item.
  final Widget loadingPlaceholder;

  @override
  Widget build(BuildContext context) {
    final error = failure;
    final Widget content;
    if (error != null) {
      content = InlineErrorBanner(
        key: const ValueKey<int>(0),
        message: context.failureText(error),
        retryLabel: retryLabel,
        onRetry: onLoadMore,
      );
    } else if (isLoadingMore) {
      content = _LoadingPlaceholder(
        key: const ValueKey<int>(1),
        child: loadingPlaceholder,
      );
    } else if (hasMore) {
      content = _LoadMoreSentinel(
        key: const ValueKey<int>(2),
        onVisible: onLoadMore,
        child: loadingPlaceholder,
      );
    } else {
      content = SizedBox(key: const ValueKey<int>(3), height: AppSpacing.lg);
    }
    return AppAnimatedSwitcher(child: content);
  }
}

class _LoadingPlaceholder extends StatelessWidget {
  const _LoadingPlaceholder({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      ExcludeSemantics(child: ShimmerScope(child: child));
}

/// Asks for the next page once, the first time it is built (a lazy list only
/// builds it when it scrolls into view).
class _LoadMoreSentinel extends StatefulWidget {
  const _LoadMoreSentinel({
    required this.onVisible,
    required this.child,
    super.key,
  });

  final VoidCallback onVisible;
  final Widget child;

  @override
  State<_LoadMoreSentinel> createState() => _LoadMoreSentinelState();
}

class _LoadMoreSentinelState extends State<_LoadMoreSentinel> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onVisible();
    });
  }

  @override
  Widget build(BuildContext context) =>
      _LoadingPlaceholder(child: widget.child);
}
