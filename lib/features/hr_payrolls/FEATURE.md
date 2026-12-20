# HR Payrolls

> Last verified: 2026-12-20
> Path: `lib/features/hr_payrolls/`

## 1. Purpose
Read-only payroll records: paginated list and single record.

## 2. Screens & routes
`/hr/payrolls` list (status chips, optional employee scope and `status` start value); `/hr/payrolls/:id` details with a link to the employee.

## 3. File map
| Layer | Key files (relative to layer folder) | Responsibility |
|-------|--------------------------------------|----------------|
| domain | entities/payroll_entity.dart, entities/payroll_enums.dart, params/get_payrolls_params.dart, params/payrolls_filter.dart, repositories/payrolls_repository.dart, usecases/get_payroll_usecase.dart, usecases/get_payrolls_usecase.dart | contracts, use cases |
| data | datasources/remote/payrolls_remote_data_source.dart, models/payroll_model.dart, models/payroll_wire.dart, repositories/payrolls_repository_impl.dart | HTTP and parsing |
| presentation | cubits/payroll_details/payroll_details_cubit.dart, cubits/payroll_details/payroll_details_state.dart, cubits/payroll_list/payroll_list_cubit.dart, mappers/payroll_active_filters.dart, mappers/payroll_labels.dart, mappers/payroll_view_mapper.dart, screens/payroll_details_screen.dart, screens/payroll_list_screen.dart, view_models/payroll_view_model.dart, widgets/payroll_card.dart, widgets/payroll_card_skeleton.dart, widgets/payroll_details_skeleton.dart, widgets/payroll_details_view.dart | state holders, screens, cards, filters, skeletons, details |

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
`PayrollListCubit` and `PayrollDetailsCubit`. Holders: `PayrollDetailsCubit`, `PayrollListCubit`. UI: `PayrollListCubit`, `PayrollDetailsCubit`.

## 8. Dependencies
- Depends on (core): core/network, core/errors, core/constants, core/helpers, core/utils, core/di, core/paging, core/services
- Depends on (features): none
- Used by (features): none yet
- DI file: `core/di/hr_payrolls_injection.dart`

## 9. Localization
Strings live under `hr.payrolls.*` and the shared `hr.common.*`.

## 10. Business rules & edge cases
Amounts are sensitive: the list never shows them, the details screen masks them until revealed and lets the user copy them.
- Every long list is paginated: a failed next page keeps the loaded items and shows the error with Retry under them.
Currency is a 3-letter code, EGP when missing. Amounts are sensitive financial data. One record is fetched through the list filtered by id.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
None known.

## 13. Changelog
- 2026-12-20 — Added the UI: screens, cards, filters, skeletons and routes.
- 2026-12-16 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection; no UI.
