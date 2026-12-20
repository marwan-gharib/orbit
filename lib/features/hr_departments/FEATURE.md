# HR Departments

> Last verified: 2026-12-20
> Path: `lib/features/hr_departments/`

## 1. Purpose
Read-only departments, paginated.

## 2. Screens & routes
`/hr/departments` list (active chips); a department opens in a bottom sheet because the API has no single-item call.

## 3. File map
| Layer | Key files (relative to layer folder) | Responsibility |
|-------|--------------------------------------|----------------|
| domain | entities/department_entity.dart, params/departments_filter.dart, params/get_departments_params.dart, repositories/departments_repository.dart, usecases/get_departments_usecase.dart | contracts, use cases |
| data | datasources/remote/departments_remote_data_source.dart, models/department_model.dart, repositories/departments_repository_impl.dart | HTTP and parsing |
| presentation | cubits/department_list/department_list_cubit.dart, mappers/department_active_filters.dart, mappers/department_view_mapper.dart, screens/department_list_screen.dart, view_models/department_view_model.dart, widgets/department_card.dart, widgets/department_card_skeleton.dart, widgets/department_detail_sheet.dart | state holders, screens, cards, filters, skeletons, details |

## 4. Entities & models
`DepartmentEntity`. Each has a matching `...Model` in `data/models/`.

## 5. Use cases
- `GetDepartmentsUseCase`

## 6. API & storage
| Endpoint | Method | Cache policy |
|----------|--------|--------------|
| `Endpoints.hrDepartments` | GET | none |

## 7. State
`DepartmentListCubit` is a Cubit (exact filters, no search). Holders: `DepartmentListCubit`. UI: `DepartmentListCubit`.

## 8. Dependencies
- Depends on (core): core/network, core/errors, core/constants, core/helpers, core/utils, core/di, core/paging, core/services
- Depends on (features): none
- Used by (features): none yet
- DI file: `core/di/hr_departments_injection.dart`

## 9. Localization
Strings live under `hr.departments.*` and the shared `hr.common.*`.

## 10. Business rules & edge cases
Manager names come from the employee name provider (best effort).
- Every long list is paginated: a failed next page keeps the loaded items and shows the error with Retry under them.
Manager names are resolved through `EmployeeNameProvider` (best effort).

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
None known.

## 13. Changelog
- 2026-12-20 — Added the UI: screens, cards, filters, skeletons and routes.
- 2026-12-16 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection; no UI.
