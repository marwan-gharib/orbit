# HR Attendance

> Last verified: 2026-12-15
> Path: `lib/features/hr_attendance/`

## 1. Purpose
Read-only attendance records: one row per employee per day with check-in/out, worked and overtime minutes, and status.

## 2. Screens & routes
- `/hr/attendance` (query `employeeId`, `employeeName`) — `AttendanceListScreen`: day strip (today by default, all dates when scoped to one employee; arrows disabled on all dates and while loading), scrollable status chip row, employee chip, paginated list. A record with a note shows a note icon; tapping the card reveals the note.

## 3. File map
| Layer | Key files (relative to feature root) | Responsibility |
|-------|--------------------------------------|----------------|
| presentation | cubits/attendance_list/attendance_list_cubit.dart | list holder over `PagedListCubit` |
| domain | entities/attendance_entity.dart + attendance_status.dart, repositories/attendance_repository.dart, usecases/get_attendance_usecase.dart, params/attendance_filter.dart + get_attendance_params.dart | contract, use case, name enrichment |
| data | datasources/remote/attendance_remote_data_source.dart, models/attendance_model.dart + attendance_wire.dart, repositories/attendance_repository_impl.dart | HTTP, parsing, enum mapping |
| presentation (UI) | screens/attendance_list_screen.dart; widgets/attendance_card(+_skeleton), attendance_day_strip, attendance_status_row; mappers/attendance_view_mapper, attendance_labels, attendance_active_filters; view_models/attendance_view_model | screen, day navigation, skeleton, UTC→local time conversion |

## 4. Entities & models
| Entity | Key fields | Model (data) | Notes |
|--------|------------|--------------|-------|
| `AttendanceEntity` | id, employeeId, date, checkIn?, checkOut?, workedMinutes, overtimeMinutes, status (`AttendanceStatus`), notes, employeeName? | `AttendanceModel` | `date` is a UTC calendar day; check-in/out are UTC instants (zone conversion belongs to the UI phase) |
| `AttendanceStatus` | present, absent, late, halfDay, onLeave, holiday, unknown | `AttendanceWire` | unknown values map to `unknown` |

## 5. Use cases
| UseCase | Input | Output | Business rule (if any) |
|---------|-------|--------|------------------------|
| `GetAttendanceUseCase` | `GetAttendanceParams(filter, page, pageSize)` | `ApiResult<PagedResult<AttendanceEntity>>` | names are resolved through `EmployeeNameProvider` after the page loads (best effort, never fails the page) |

## 6. API & storage
| Endpoint / key | Method | Used by (datasource method) | Cache policy |
|----------------|--------|-----------------------------|--------------|
| `Endpoints.hrAttendance` (trailing slash) | GET | `AttendanceRemoteDataSource.getAttendance` | none (names are cached by the provider) |

## 7. State
- Cubit: `AttendanceListCubit` — Cubit (reason: filters but no search-as-you-type; extends `PagedListCubit`)
- States: core `PagedListState`
- Transitions: as in the base class
- Pagination: page number, `AppConsts.hrListPageSize`, `hasMore` from `next`

## 8. Dependencies
- Depends on (core): core/widgets (lists and details kits), core/animations, core/router (HrRouteLocations), core/i18n, core/network (BaseApiClient), core/errors (ErrorMapper), core/constants (Endpoints, ApiKeys, HrApiKeys, HrWireValues, AppConsts), core/helpers (JsonReader, QueryParams, PagedEnvelope), core/utils (ApiResult, PagedResult, PagedResultMapping), core/paging, core/di, core/services (EmployeeNameProvider)
- Depends on (features): none directly: names come through the core `EmployeeNameProvider` (implemented by `hr_employees`)
- Used by (features): none yet
- DI file: `core/di/hr_attendance_injection.dart`

## 9. Localization
Strings live under `hr.attendance.*` and `hr.common.*` (incl. `hr.common.all`).

## 10. Business rules & edge cases
- Only one exact date can be filtered (no range endpoint); a month view needs a backend range filter.
- Worked minutes are taken from the server as is.
- Filters are exact match; an unset filter is not sent. Filter objects are immutable values: the UI phase builds a new one per change.
- Permissions are not applied yet: the backend returns all HR data to every user; role-based visibility is a later phase.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
- The backend filters one exact date only; a month view needs a range filter from the backend.

## 13. Changelog
- 2026-12-01 — UI added: attendance list with day strip, status filter and skeletons.
- 2026-11-27 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection (part 1); no UI.
- 2026-12-15 — Status filter is now a scrollable chip row (filter sheet removed); day arrows are disabled while the list loads.
