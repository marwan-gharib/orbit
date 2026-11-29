/// Kind of employment contract.
enum ContractType {
  permanent,
  fixedTerm,
  temporary,
  intern,
  contractor,
  unknown,
}

/// Lifecycle state of a contract.
enum ContractStatus { draft, running, expired, terminated, unknown }

/// Currency a contract wage is paid in.
enum ContractCurrency { egp, usd, unknown }
