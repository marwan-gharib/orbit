import 'package:flutter/material.dart';

import 'package:orbit/core/widgets/status_badge.dart';

/// What the document screens show: display-ready text only.
final class DocumentViewModel {
  const DocumentViewModel({
    required this.id,
    required this.name,
    required this.typeLabel,
    required this.typeIcon,
    required this.employeeId,
    required this.employeeName,
    required this.expiryLabel,
    required this.expiryTone,
    required this.expiryDateLabel,
    required this.uploadedByLabel,
    required this.uploadedByName,
    required this.uploadedOnLabel,
    required this.uploadedAtLabel,
  });

  final int id;
  final String name;
  final String typeLabel;
  final IconData typeIcon;
  final int employeeId;
  final String employeeName;

  /// "Expired", "Expires in 5 days", "Valid until …" or "No expiry".
  final String expiryLabel;
  final AppStatus expiryTone;
  final String expiryDateLabel;

  /// "Uploaded by Sara Ali" (list card) and the bare name (details).
  final String uploadedByLabel;
  final String uploadedByName;

  /// "Uploaded 28 Oct 2026" (list card) and the bare date (details).
  final String uploadedOnLabel;
  final String uploadedAtLabel;
}
