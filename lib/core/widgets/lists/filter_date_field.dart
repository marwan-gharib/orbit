import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/widgets/app_text_field.dart';

/// Read-only field that opens the date picker and shows the picked day. The
/// value is a calendar day (UTC midnight); the field can be cleared.
class FilterDateField extends StatefulWidget {
  const FilterDateField({
    required this.label,
    required this.value,
    required this.format,
    required this.onChanged,
    required this.clearTooltip,
    super.key,
  });

  final String label;
  final DateTime? value;

  /// Turns the day into the localized text shown in the field.
  final String Function(DateTime day) format;
  final ValueChanged<DateTime?> onChanged;
  final String clearTooltip;

  @override
  State<FilterDateField> createState() => _FilterDateFieldState();
}

class _FilterDateFieldState extends State<FilterDateField> {
  static const int _firstYear = 2000;
  static const int _lastYear = 2100;
  static const double _clearIconSize = 20;

  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: _textFor(widget.value));
  }

  @override
  void didUpdateWidget(covariant FilterDateField oldWidget) {
    super.didUpdateWidget(oldWidget);
    final text = _textFor(widget.value);
    if (_controller.text != text) _controller.text = text;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _textFor(DateTime? day) => day == null ? '' : widget.format(day);

  Future<void> _pick() async {
    final current = widget.value;
    final picked = await showDatePicker(
      context: context,
      initialDate: current == null
          ? DateTime.now()
          : DateTime(current.year, current.month, current.day),
      firstDate: DateTime(_firstYear),
      lastDate: DateTime(_lastYear),
    );
    if (!mounted || picked == null) return;
    widget.onChanged(DateTime.utc(picked.year, picked.month, picked.day));
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentDirectional.centerEnd,
      children: [
        Semantics(
          button: true,
          label: widget.label,
          excludeSemantics: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _pick,
            child: IgnorePointer(
              child: AppTextField(
                controller: _controller,
                label: widget.label,
                readOnly: true,
                prefixIcon: const Icon(Icons.event_rounded),
              ),
            ),
          ),
        ),
        AnimatedVisibility(
          visible: widget.value != null,
          collapseSize: false,
          axis: Axis.horizontal,
          child: IconButton(
            tooltip: widget.clearTooltip,
            onPressed: () => widget.onChanged(null),
            icon: Icon(
              Icons.close_rounded,
              size: Responsive.adapt(_clearIconSize),
            ),
          ),
        ),
      ],
    );
  }
}
