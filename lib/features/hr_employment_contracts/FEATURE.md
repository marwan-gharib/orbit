# HR Employment Contracts

> Last verified: 2026-12-15
> Path: `lib/features/hr_employment_contracts/`

## 1. Purpose
Read-only employment contracts: a searchable, filterable list and a single-contract lookup.

## 2. Screens & routes
- `/hr/contracts` (query `employeeId`, `employeeName`) — `ContractListScreen`: search as you type (debounced), filter sheet (status, type, currency, start and end date ranges), removable chips, paginated list.
- `/hr/contracts/:id` — `ContractDetailsScreen`: header, contract data, period, wage (hidden until revealed), link to the employee, record dates.

## 3. File map
| Layer | Key files (relative to feature root) | Responsibility |
|-------|--------------------------------------|----------------|
| presentation | blocs/contract_list/contract_list_bloc.dart, cubits/contract_details/contract_details_cubit.dart + contract_details_state.dart | list and detail holders |
| domain | entities/contract_entity.dart + contract_enums.dart, repositories/contracts_repository.dart, usecases/get_contracts_usecase.dart + get_contract_usecase.dart, params/contracts_filter.dart + get_contracts_params.dart | contract and use cases |
| data | datasources/remote/contracts_remote_data_source.dart, models/contract_model.dart + contract_wire.dart, repositories/contracts_repository_impl.dart | HTTP, parsing, enum mapping |
| presentation (UI) | screens/contract_list_screen.dart + contract_details_screen.dart; widgets/contract_card(+_skeleton), contract_details_view(+_skeleton), contract_filter_sheet; mappers/contract_view_mapper, contract_labels, contract_active_filters; view_models/contract_view_model | screens and skeletons |

## 4. Entities & models
| Entity | Key fields | Model (data) | Notes |
|--------|------------|--------------|-------|
| `ContractEntity` | id, number, employeeId, employeeFirstName/LastName, type, startDate, endDate?, positionId, positionTitle, scheduleId, scheduleName, wage (`num`), currency, status, createdAt, updatedAt | `ContractModel` | `endDate` is null for permanent contracts; `wage` is sensitive; `wage` also accepts a numeric string |
| `ContractType`, `ContractStatus`, `ContractCurrency` | see `contract_enums.dart` | `ContractWire` | unknown values map to `unknown` |

## 5. Use cases
| UseCase | Input | Output | Business rule (if any) |
|---------|-------|--------|------------------------|
| `GetContractsUseCase` | `GetContractsParams(filter, page, pageSize)` | `ApiResult<PagedResult<ContractEntity>>` | none |
| `GetContractUseCase` | `int contractId` | `ApiResult<ContractEntity>` | a missing contract fails with `NotFoundFailure` |

## 6. API & storage
| Endpoint / key | Method | Used by (datasource method) | Cache policy |
|----------------|--------|-----------------------------|--------------|
| `Endpoints.hrContracts` (trailing slash) | GET | `ContractsRemoteDataSource.getContracts` | none |
| `Endpoints.hrContracts` + `?contract_id=` | GET | `ContractsRemoteDataSource.getContract` (response wrapped in `{contract: ...}`) | none |

## 7. State
- Bloc: `ContractListBloc` — Bloc (reason: debounced search; extends `PagedListBloc`)
- Cubit: `ContractDetailsCubit` — Cubit (single load)
- States: core `PagedListState`; details: `ContractDetailsLoading`, `ContractDetailsSuccess(contract)`, `ContractDetailsError(Failure)`
- Transitions: `PagedListStarted` / `FilterChanged` / `SearchChanged` (debounced `AppConsts.hrSearchDebounce`) / `RefreshRequested` / `LoadMoreRequested`; details `load(contractId)`
- Pagination: page number, `AppConsts.hrListPageSize`, `hasMore` from `next`

## 8. Dependencies
- Depends on (core): core/widgets (lists and details kits), core/animations, core/router (HrRouteLocations), core/i18n, core/network (BaseApiClient), core/errors (ErrorMapper), core/constants (Endpoints, ApiKeys, HrApiKeys, HrWireValues, AppConsts), core/helpers (JsonReader, QueryParams, PagedEnvelope), core/utils (ApiResult, PagedResult, PagedResultMapping), core/paging, core/di
- Depends on (features): none
- Used by (features): none yet
- DI file: `core/di/hr_employment_contracts_injection.dart`

## 9. Localization
Strings live under `hr.contracts.*` and `hr.common.*`.

## 10. Business rules & edge cases
- `search` matches contract number, employee name and position title (every word must match).
- `contractNumber` is sent as the exact `contract_number` filter, which the backend description lists but the collection example omits.
- Filters are exact match; an unset filter is not sent. Filter objects are immutable values: the UI phase builds a new one per change.
- Permissions are not applied yet: the backend returns all HR data to every user; role-based visibility is a later phase.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
- none

## 13. Changelog
- 2026-12-01 — UI added: contract list and details with search, filters and skeletons.
- 2026-11-27 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection (part 1); no UI.
- 2026-12-15 — The contract type badge shows a badge icon instead of a bare white dot (list card and details header).
