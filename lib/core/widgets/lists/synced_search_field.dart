import 'package:flutter/material.dart';

import 'package:orbit/core/widgets/lists/list_search_field.dart';

/// A [ListSearchField] that stays in step with the search the list is really
/// showing: when [value] changes from outside (a chip removed, "clear
/// filters" pressed) the text follows.
///
/// With [submitOnly] (the default) a search runs when the user submits or
/// clears the box; otherwise on every change, which suits a Bloc that
/// debounces its search events.
class SyncedSearchField extends StatefulWidget {
  const SyncedSearchField({
    required this.value,
    required this.hint,
    required this.clearTooltip,
    required this.onSearch,
    this.submitOnly = true,
    this.leading,
    super.key,
  });

  /// The search text of the filter the list is showing (`null` for none).
  final String? value;
  final String hint;
  final String clearTooltip;

  /// Called with the text to search for; an empty string means "no search".
  final ValueChanged<String> onSearch;
  final bool submitOnly;
  final Widget? leading;

  @override
  State<SyncedSearchField> createState() => _SyncedSearchFieldState();
}

class _SyncedSearchFieldState extends State<SyncedSearchField> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.value ?? '',
  );

  @override
  void didUpdateWidget(covariant SyncedSearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    final next = widget.value ?? '';
    if (widget.value != oldWidget.value && _controller.text.trim() != next) {
      _controller.text = next;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListSearchField(
    controller: _controller,
    hint: widget.hint,
    clearTooltip: widget.clearTooltip,
    leading: widget.leading,
    onChanged: widget.submitOnly ? null : widget.onSearch,
    onSubmitted: (text) => widget.onSearch(text.trim()),
    onCleared: () => widget.onSearch(''),
  );
}
