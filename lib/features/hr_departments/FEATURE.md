# HR Departments

> Last verified: 2026-12-16
> Path: `lib/features/hr_departments/`

## 1. Purpose
Read-only departments, paginated.

## 2. Screens & routes
None yet (UI is a later phase).

## 3. File map
| Layer | Key files (relative to layer folder) | Responsibility |
|-------|--------------------------------------|----------------|
| domain | entities/department_entity.dart, params/departments_filter.dart, params/get_departments_params.dart, repositories/departments_repository.dart, usecases/get_departments_usecase.dart | contracts, use cases |
| data | datasources/remote/departments_remote_data_source.dart, models/department_model.dart, repositories/departments_repository_impl.dart | HTTP and parsing |
| presentation | cubits/department_list/department_list_cubit.dart | state holders |

## 4. Entities & models
`DepartmentEntity`. Each has a matching `...Model` in `data/models/`.

## 5. Use cases
- `GetDepartmentsUseCase`

## 6. API & storage
| Endpoint | Method | Cache policy |
|----------|--------|--------------|
| `Endpoints.hrDepartments` | GET | none |

## 7. State
`DepartmentListCubit` is a Cubit (exact filters, no search). Holders: `DepartmentListCubit`.

## 8. Dependencies
- Depends on (core): core/network, core/errors, core/constants, core/helpers, core/utils, core/di, core/paging, core/services
- Depends on (features): none
- Used by (features): none yet
- DI file: `core/di/hr_departments_injection.dart`

## 9. Localization
None yet (no UI).

## 10. Business rules & edge cases
Manager names are resolved through `EmployeeNameProvider` (best effort).

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
UI, view models and mappers are not built.

## 13. Changelog
- 2026-12-16 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection; no UI.
