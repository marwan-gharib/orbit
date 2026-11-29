# HR Employee History

> Last verified: 2026-11-27
> Path: `lib/features/hr_employee_history/`

## 1. Purpose
Read-only career history of employees (promotions, transfers, salary, status and position changes): a searchable list and a single-entry lookup.

## 2. Screens & routes
None yet. This feature ships data, domain and state layers only; screens and routes come in the UI phase.

## 3. File map
| Layer | Key files (relative to feature root) | Responsibility |
|-------|--------------------------------------|----------------|
| presentation | blocs/employee_history_list/employee_history_list_bloc.dart, cubits/history_entry_details/… | list and detail holders |
| domain | entities/history_entry_entity.dart + change_type.dart, repositories/employee_history_repository.dart, usecases/get_employee_history_usecase.dart + get_history_entry_usecase.dart, params/employee_history_filter.dart + get_employee_history_params.dart | contract and use cases |
| data | datasources/remote/employee_history_remote_data_source.dart, models/history_entry_model.dart + history_wire.dart, repositories/employee_history_repository_impl.dart | HTTP, parsing, enum mapping |

## 4. Entities & models
| Entity | Key fields | Model (data) | Notes |
|--------|------------|--------------|-------|
| `HistoryEntryEntity` | id, employeeId, employeeFirstName/LastName, employeeCode, changeType, oldValue, newValue, notes, changeDate, recordedById?, recordedByFirstName/LastName, createdAt | `HistoryEntryModel` | old/new values are free-form strings (also for salary) |
| `ChangeType` | promotion, transfer, salaryChange, statusChange, positionChange, other, unknown | `HistoryWire` | unknown values map to `unknown` |

## 5. Use cases
| UseCase | Input | Output | Business rule (if any) |
|---------|-------|--------|------------------------|
| `GetEmployeeHistoryUseCase` | `GetEmployeeHistoryParams(filter, page, pageSize)` | `ApiResult<PagedResult<HistoryEntryEntity>>` | none |
| `GetHistoryEntryUseCase` | `int historyId` | `ApiResult<HistoryEntryEntity>` | missing → `NotFoundFailure` |

## 6. API & storage
| Endpoint / key | Method | Used by (datasource method) | Cache policy |
|----------------|--------|-----------------------------|--------------|
| `Endpoints.hrEmployeeHistory` (trailing slash) | GET | `EmployeeHistoryRemoteDataSource.getEmployeeHistory` | none |
| `Endpoints.hrEmployeeHistory` + `?history_id=` | GET | `EmployeeHistoryRemoteDataSource.getHistoryEntry` (wrapped in `{history: ...}`) | none |

## 7. State
- Bloc: `EmployeeHistoryListBloc` — Bloc (reason: debounced search; extends `PagedListBloc`)
- Cubit: `HistoryEntryDetailsCubit` (single load)
- States: core `PagedListState`; details `Loading/Success/Error`
- Transitions: as in `hr_employment_contracts`
- Pagination: page number, `AppConsts.hrListPageSize`, `hasMore` from `next`

## 8. Dependencies
- Depends on (core): core/network (BaseApiClient), core/errors (ErrorMapper), core/constants (Endpoints, ApiKeys, HrApiKeys, HrWireValues, AppConsts), core/helpers (JsonReader, QueryParams, PagedEnvelope), core/utils (ApiResult, PagedResult, PagedResultMapping), core/paging, core/di
- Depends on (features): none
- Used by (features): none yet
- DI file: `core/di/hr_employee_history_injection.dart`

## 9. Localization
None yet (no UI). Failure copy is produced by `ErrorMapper`.

## 10. Business rules & edge cases
- Rows are created by the backend when employee or contract data changes; the app never writes history.
- Filters are exact match; an unset filter is not sent. Filter objects are immutable values: the UI phase builds a new one per change.
- Permissions are not applied yet: the backend returns all HR data to every user; role-based visibility is a later phase.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
- none

## 13. Changelog
- 2026-11-27 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection (part 1); no UI.
