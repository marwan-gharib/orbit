import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/lists/filter_choice.dart';
import 'package:orbit/core/widgets/lists/filter_choice_group.dart';
import 'package:orbit/core/widgets/lists/filter_date_range_fields.dart';
import 'package:orbit/core/widgets/lists/filter_sheet_scaffold.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/document_type.dart';
import 'package:orbit/features/hr_employee_documents/domain/params/documents_filter.dart';
import 'package:orbit/features/hr_employee_documents/presentation/mappers/document_labels.dart';

/// Filter sheet of the document list (type and expiry range); returns the new
/// filter when applied.
class DocumentFilterSheet extends StatefulWidget {
  const DocumentFilterSheet({required this.filter, super.key});

  final DocumentsFilter filter;

  @override
  State<DocumentFilterSheet> createState() => _DocumentFilterSheetState();
}

class _DocumentFilterSheetState extends State<DocumentFilterSheet> {
  late DocumentType? _type = widget.filter.documentType;
  late DateTime? _expiryFrom = widget.filter.expiryDateFrom;
  late DateTime? _expiryTo = widget.filter.expiryDateTo;

  void _apply() => context.pop(
    widget.filter.copyWith(
      documentType: () => _type,
      expiryDateFrom: () => _expiryFrom,
      expiryDateTo: () => _expiryTo,
    ),
  );

  void _reset() => setState(() {
    _type = null;
    _expiryFrom = null;
    _expiryTo = null;
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.documents.filter;
    final gap = SizedBox(height: AppSpacing.lg);

    return FilterSheetScaffold(
      title: l.title,
      applyLabel: t.hr.common.applyFilters,
      resetLabel: t.hr.common.resetFilters,
      onApply: _apply,
      onReset: _reset,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FilterChoiceGroup<DocumentType>(
            label: l.type,
            selected: _type,
            onChanged: (value) => setState(() => _type = value),
            choices: [
              for (final type in DocumentType.values)
                if (type != DocumentType.unknown)
                  FilterChoice(
                    value: type,
                    label: DocumentLabels.type(type, t),
                    icon: DocumentLabels.icon(type),
                  ),
            ],
          ),
          gap,
          FilterDateRangeFields(
            fromLabel: l.expiryFrom,
            toLabel: l.expiryTo,
            from: _expiryFrom,
            to: _expiryTo,
            format: Formatters.crmDate,
            clearTooltip: t.hr.common.clearDate,
            onFromChanged: (value) => setState(() => _expiryFrom = value),
            onToChanged: (value) => setState(() => _expiryTo = value),
          ),
          gap,
        ],
      ),
    );
  }
}
