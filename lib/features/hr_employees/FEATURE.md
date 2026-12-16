# HR Employees

> Last verified: 2026-12-15
> Path: `lib/features/hr_employees/`

## 1. Purpose
Read-only employee directory (filterable list, one-employee lookup) and the implementation of the core `EmployeeNameProvider`, so other HR features can show employee names without importing this feature.

## 2. Screens & routes
- `/hr/employees` — `EmployeeListScreen`: scrollable status chip row (All first) with a filter button, filter sheet (type, gender, hire date), removable filter chips, paginated list with skeletons.
- `/hr/employees/:id` — `EmployeeDetailsScreen`: header, contact, employment and personal sections, and Related records (opens attendance, skills, contracts, documents and history scoped to the employee); national id masked until revealed; a revealed value can be copied with a long press.

## 3. File map
| Layer | Key files (relative to feature root) | Responsibility |
|-------|--------------------------------------|----------------|
| presentation | cubits/employee_list/employee_list_cubit.dart, cubits/employee_details/… | list and detail holders |
| domain | entities/employee_entity.dart + employee_enums.dart, repositories/employees_repository.dart, usecases/get_employees_usecase.dart + get_employee_usecase.dart, params/employees_filter.dart + get_employees_params.dart | contract and use cases |
| data | datasources/remote/employees_remote_data_source.dart, models/employee_model.dart + employee_wire.dart, repositories/employees_repository_impl.dart, services/employee_name_provider_impl.dart | HTTP, parsing, name cache |
| presentation (UI) | screens/employee_list_screen.dart + employee_details_screen.dart; widgets/employee_card(+_skeleton), employee_status_bar, employee_filter_sheet, employee_details_view(+_skeleton); mappers/employee_view_mapper, employee_labels, employee_active_filters; models/employee_related_section; view_models/employee_view_model | screens, loading skeletons with the same layout, view-model mapping |

## 4. Entities & models
| Entity | Key fields | Model (data) | Notes |
|--------|------------|--------------|-------|
| `EmployeeEntity` | id, firstName, lastName (`fullName`), roleName, employeeCode, workEmail, phone, nationalId, gender, employmentStatus, employmentType, hireDate?, departmentId?, managerId?, positionId?, scheduleId?, branchId? | `EmployeeModel` | `phone` and `nationalId` are sensitive; the role is exposed by name only (the response has no role id) |
| `EmployeeGender`, `EmploymentStatus`, `EmploymentType` | see `employee_enums.dart` | `EmployeeWire` | status includes `probation`; gender parsing is case-insensitive |

## 5. Use cases
| UseCase | Input | Output | Business rule (if any) |
|---------|-------|--------|------------------------|
| `GetEmployeesUseCase` | `GetEmployeesParams(filter, page, pageSize)` | `ApiResult<PagedResult<EmployeeEntity>>` | none |
| `GetEmployeeUseCase` | `int employeeId` | `ApiResult<EmployeeEntity>` | the directory has no single-item route: it is the list filtered by id; an empty page fails with `NotFoundFailure` |

## 6. API & storage
| Endpoint / key | Method | Used by (datasource method) | Cache policy |
|----------------|--------|-----------------------------|--------------|
| `Endpoints.authEmployees` (trailing slash) | GET | `EmployeesRemoteDataSource.getEmployees` / `getEmployee` (page size 1) | none; names are cached by `EmployeeNameProviderImpl` |

## 7. State
- Cubits: `EmployeeListCubit` — Cubit (no search; extends `PagedListCubit`), `EmployeeDetailsCubit` (single load)
- States: core `PagedListState`; details `EmployeeDetailsLoading`, `EmployeeDetailsSuccess(employee)`, `EmployeeDetailsError(Failure)`
- Transitions: as in the base class; details `load(employeeId)`
- Pagination: page number, `AppConsts.hrListPageSize`, `hasMore` from `next`

## 8. Dependencies
- Depends on (core): core/widgets (lists and details kits), core/animations, core/router (HrRouteLocations), core/i18n, core/network (BaseApiClient), core/errors (ErrorMapper), core/constants (Endpoints, ApiKeys, HrApiKeys, HrWireValues, AppConsts), core/helpers (JsonReader, QueryParams, PagedEnvelope), core/utils (ApiResult, PagedResult, PagedResultMapping), core/paging, core/di, core/services (EmployeeNameProvider), core/network/session (SessionExpiredNotifier)
- Depends on (features): none
- Used by (features): `hr_attendance`, `hr_employee_skills` — through the core `EmployeeNameProvider` only (no direct import)
- DI file: `core/di/hr_employees_injection.dart`

## 9. Localization
Strings live under `hr.employees.*` and `hr.common.*` (incl. `hr.common.all`) in `assets/i18n/en.i18n.json` (English only for now).

## 10. Business rules & edge cases
- `EmployeeNameProviderImpl` (data/services) keeps only `id → full name`; concurrent lookups for one id share a call, at most `AppConsts.hrNameLookupConcurrency` lookups run at once across all callers, a failed lookup is never cached, and the cache empties itself whenever `SessionExpiredNotifier.currentGeneration` changes (logout, expiry, new sign-in). `invalidate(id)` and `clear()` exist for explicit resets.
- The directory cannot filter by several ids, so a page of N unknown employees costs up to N single calls the first time; ask the backend for an `ids` filter to reduce this.
- Gender is sent lowercase (`male`) and received capitalized (`Male`).
- Filters are exact match; an unset filter is not sent. Filter objects are immutable values: the UI phase builds a new one per change.
- Permissions are not applied yet: the backend returns all HR data to every user; role-based visibility is a later phase.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
- The debug network logger prints response bodies, so phone, national id and wage can appear in debug logs; the cache itself never stores them.

## 13. Changelog
- 2026-12-01 — Employee details gain a Related records section (attendance, skills, contracts, documents, history) that opens each list scoped to the employee.
- 2026-11-29 — UI added: employee list and details screens, search, filters, skeletons.
- 2026-11-27 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection (part 1); no UI.
- 2026-12-15 — First-name search removed (the backend does not support it). The header is now a status chip row plus the filter button; list cards no longer show late while scrolling (core list rows).
