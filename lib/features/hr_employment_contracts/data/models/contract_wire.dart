import 'package:orbit/core/constants/hr_wire_values.dart';
import 'package:orbit/features/hr_employment_contracts/domain/entities/contract_enums.dart';

/// Maps the backend's enum values to domain enums and back. Unrecognized
/// values become `unknown`; `unknown` is never sent as a filter.
abstract final class ContractWire {
  static ContractType type(String? raw) => switch (raw?.trim().toLowerCase()) {
    HrWireValues.contractTypePermanent => ContractType.permanent,
    HrWireValues.contractTypeFixedTerm => ContractType.fixedTerm,
    HrWireValues.contractTypeTemporary => ContractType.temporary,
    HrWireValues.contractTypeIntern => ContractType.intern,
    HrWireValues.contractTypeContractor => ContractType.contractor,
    _ => ContractType.unknown,
  };

  static String? typeToWire(ContractType? value) => switch (value) {
    ContractType.permanent => HrWireValues.contractTypePermanent,
    ContractType.fixedTerm => HrWireValues.contractTypeFixedTerm,
    ContractType.temporary => HrWireValues.contractTypeTemporary,
    ContractType.intern => HrWireValues.contractTypeIntern,
    ContractType.contractor => HrWireValues.contractTypeContractor,
    ContractType.unknown || null => null,
  };

  static ContractStatus status(String? raw) =>
      switch (raw?.trim().toLowerCase()) {
        HrWireValues.contractStatusDraft => ContractStatus.draft,
        HrWireValues.contractStatusRunning => ContractStatus.running,
        HrWireValues.contractStatusExpired => ContractStatus.expired,
        HrWireValues.contractStatusTerminated => ContractStatus.terminated,
        _ => ContractStatus.unknown,
      };

  static String? statusToWire(ContractStatus? value) => switch (value) {
    ContractStatus.draft => HrWireValues.contractStatusDraft,
    ContractStatus.running => HrWireValues.contractStatusRunning,
    ContractStatus.expired => HrWireValues.contractStatusExpired,
    ContractStatus.terminated => HrWireValues.contractStatusTerminated,
    ContractStatus.unknown || null => null,
  };

  static ContractCurrency currency(String? raw) =>
      switch (raw?.trim().toUpperCase()) {
        HrWireValues.currencyEgp => ContractCurrency.egp,
        HrWireValues.currencyUsd => ContractCurrency.usd,
        _ => ContractCurrency.unknown,
      };

  static String? currencyToWire(ContractCurrency? value) => switch (value) {
    ContractCurrency.egp => HrWireValues.currencyEgp,
    ContractCurrency.usd => HrWireValues.currencyUsd,
    ContractCurrency.unknown || null => null,
  };
}
