# HR Payrolls

> Last verified: 2026-12-16
> Path: `lib/features/hr_payrolls/`

## 1. Purpose
Read-only payroll records: paginated list and single record.

## 2. Screens & routes
None yet (UI is a later phase).

## 3. File map
| Layer | Key files (relative to layer folder) | Responsibility |
|-------|--------------------------------------|----------------|
| domain | entities/payroll_entity.dart, entities/payroll_enums.dart, params/get_payrolls_params.dart, params/payrolls_filter.dart, repositories/payrolls_repository.dart, usecases/get_payroll_usecase.dart, usecases/get_payrolls_usecase.dart | contracts, use cases |
| data | datasources/remote/payrolls_remote_data_source.dart, models/payroll_model.dart, models/payroll_wire.dart, repositories/payrolls_repository_impl.dart | HTTP and parsing |
| presentation | cubits/payroll_details/payroll_details_cubit.dart, cubits/payroll_details/payroll_details_state.dart, cubits/payroll_list/payroll_list_cubit.dart | state holders |

## 4. Entities & models
`PayrollEntity`. Each has a matching `...Model` in `data/models/`.

## 5. Use cases
- `GetPayrollUseCase`
- `GetPayrollsUseCase`

## 6. API & storage
| Endpoint | Method | Cache policy |
|----------|--------|--------------|
| `Endpoints.hrPayrolls` | GET | none |

## 7. State
`PayrollListCubit` and `PayrollDetailsCubit`. Holders: `PayrollDetailsCubit`, `PayrollListCubit`.

## 8. Dependencies
- Depends on (core): core/network, core/errors, core/constants, core/helpers, core/utils, core/di, core/paging, core/services
- Depends on (features): none
- Used by (features): none yet
- DI file: `core/di/hr_payrolls_injection.dart`

## 9. Localization
None yet (no UI).

## 10. Business rules & edge cases
Currency is a 3-letter code, EGP when missing. Amounts are sensitive financial data. One record is fetched through the list filtered by id.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
UI, view models and mappers are not built.

## 13. Changelog
- 2026-12-16 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection; no UI.
