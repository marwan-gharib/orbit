# HR Work Schedules

> Last verified: 2026-12-16
> Path: `lib/features/hr_work_schedules/`

## 1. Purpose
Read-only work schedules with their daily lines: paginated list and single schedule.

## 2. Screens & routes
None yet (UI is a later phase).

## 3. File map
| Layer | Key files (relative to layer folder) | Responsibility |
|-------|--------------------------------------|----------------|
| domain | entities/schedule_line_entity.dart, entities/schedule_weekday.dart, entities/work_schedule_entity.dart, params/get_work_schedules_params.dart, params/work_schedules_filter.dart, repositories/work_schedules_repository.dart, usecases/get_work_schedule_usecase.dart, usecases/get_work_schedules_usecase.dart | contracts, use cases |
| data | datasources/remote/work_schedules_remote_data_source.dart, models/schedule_line_model.dart, models/work_schedule_model.dart, repositories/work_schedules_repository_impl.dart | HTTP and parsing |
| presentation | blocs/work_schedule_list/work_schedule_list_bloc.dart, cubits/work_schedule_details/work_schedule_details_cubit.dart, cubits/work_schedule_details/work_schedule_details_state.dart | state holders |

## 4. Entities & models
`ScheduleLineEntity`, `WorkScheduleEntity`. Each has a matching `...Model` in `data/models/`.

## 5. Use cases
- `GetWorkScheduleUseCase`
- `GetWorkSchedulesUseCase`

## 6. API & storage
| Endpoint | Method | Cache policy |
|----------|--------|--------------|
| `Endpoints.hrWorkSchedules` | GET | none |

## 7. State
`WorkScheduleListBloc` is a Bloc (debounced search); `WorkScheduleDetailsCubit` for one schedule. Holders: `WorkScheduleListBloc`, `WorkScheduleDetailsCubit`.

## 8. Dependencies
- Depends on (core): core/network, core/errors, core/constants, core/helpers, core/utils, core/di, core/paging
- Depends on (features): none
- Used by (features): none yet
- DI file: `core/di/hr_work_schedules_injection.dart`

## 9. Localization
None yet (no UI).

## 10. Business rules & edge cases
Weekday numbering is Saturday = 0. Line times are wall-clock strings in the schedule timezone.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
UI, view models and mappers are not built.

## 13. Changelog
- 2026-12-16 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection; no UI.
