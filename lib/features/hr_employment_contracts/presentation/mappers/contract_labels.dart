import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_employment_contracts/domain/entities/contract_enums.dart';

/// Localized text and badge tone of the contract enums.
abstract final class ContractLabels {
  static String type(ContractType type, Translations t) {
    final l = t.hr.contracts.type;
    return switch (type) {
      ContractType.permanent => l.permanent,
      ContractType.fixedTerm => l.fixedTerm,
      ContractType.temporary => l.temporary,
      ContractType.intern => l.intern,
      ContractType.contractor => l.contractor,
      ContractType.unknown => l.unknown,
    };
  }

  static String status(ContractStatus status, Translations t) {
    final l = t.hr.contracts.status;
    return switch (status) {
      ContractStatus.draft => l.draft,
      ContractStatus.running => l.running,
      ContractStatus.expired => l.expired,
      ContractStatus.terminated => l.terminated,
      ContractStatus.unknown => l.unknown,
    };
  }

  static AppStatus statusTone(ContractStatus status) => switch (status) {
    ContractStatus.running => AppStatus.success,
    ContractStatus.draft => AppStatus.info,
    ContractStatus.expired => AppStatus.warning,
    ContractStatus.terminated => AppStatus.error,
    ContractStatus.unknown => AppStatus.neutral,
  };

  static String currency(ContractCurrency currency, Translations t) {
    final l = t.hr.contracts.currency;
    return switch (currency) {
      ContractCurrency.egp => l.egp,
      ContractCurrency.usd => l.usd,
      ContractCurrency.unknown => l.unknown,
    };
  }

  /// ISO code for money formatting, or `null` when the currency is unknown.
  static String? currencyCode(ContractCurrency currency) => switch (currency) {
    ContractCurrency.egp => 'EGP',
    ContractCurrency.usd => 'USD',
    ContractCurrency.unknown => null,
  };
}
