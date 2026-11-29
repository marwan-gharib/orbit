import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/widgets/app_text_field.dart';

/// Search field of a list screen: leading search icon (or a [leading] widget
/// such as a "search in" menu), an animated clear button, and the keyboard's
/// search action. The screen decides when to query: on every change (debounced
/// by its Bloc) or only on submit.
class ListSearchField extends StatefulWidget {
  const ListSearchField({
    required this.hint,
    required this.clearTooltip,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.onCleared,
    this.leading,
    super.key,
  });

  final String hint;
  final String clearTooltip;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onCleared;

  /// Replaces the search icon, for example with a field chooser.
  final Widget? leading;

  @override
  State<ListSearchField> createState() => _ListSearchFieldState();
}

class _ListSearchFieldState extends State<ListSearchField> {
  static const double _clearIconSize = 20;

  TextEditingController? _ownController;

  TextEditingController get _controller =>
      widget.controller ?? (_ownController ??= TextEditingController());

  @override
  void dispose() {
    _ownController?.dispose();
    super.dispose();
  }

  void _clear() {
    _controller.clear();
    widget.onChanged?.call('');
    widget.onCleared?.call();
  }

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      controller: _controller,
      label: widget.hint,
      textInputAction: TextInputAction.search,
      prefixIcon: widget.leading ?? const Icon(Icons.search_rounded),
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onSubmitted,
      suffixIcon: ValueListenableBuilder<TextEditingValue>(
        valueListenable: _controller,
        builder: (context, value, _) => AppAnimatedSwitcher(
          child: value.text.isEmpty
              ? const SizedBox.shrink(key: ValueKey<bool>(false))
              : IconButton(
                  key: const ValueKey<bool>(true),
                  tooltip: widget.clearTooltip,
                  onPressed: _clear,
                  icon: Icon(
                    Icons.close_rounded,
                    size: Responsive.adapt(_clearIconSize),
                  ),
                ),
        ),
      ),
    );
  }
}
