import 'package:equatable/equatable.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/document_entity.dart';

sealed class DocumentDetailsState extends Equatable {
  const DocumentDetailsState();

  @override
  List<Object?> get props => const [];
}

final class DocumentDetailsLoading extends DocumentDetailsState {
  const DocumentDetailsLoading();
}

final class DocumentDetailsSuccess extends DocumentDetailsState {
  const DocumentDetailsSuccess(this.document);

  final DocumentEntity document;

  @override
  List<Object?> get props => [document];
}

final class DocumentDetailsError extends DocumentDetailsState {
  const DocumentDetailsError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
