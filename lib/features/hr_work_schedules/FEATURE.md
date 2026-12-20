# HR Work Schedules

> Last verified: 2026-12-20
> Path: `lib/features/hr_work_schedules/`

## 1. Purpose
Read-only work schedules with their daily lines: paginated list and single schedule.

## 2. Screens & routes
`/hr/work-schedules` list (search, active chips); `/hr/work-schedules/:id` details with the daily lines.

## 3. File map
| Layer | Key files (relative to layer folder) | Responsibility |
|-------|--------------------------------------|----------------|
| domain | entities/schedule_line_entity.dart, entities/schedule_weekday.dart, entities/work_schedule_entity.dart, params/get_work_schedules_params.dart, params/work_schedules_filter.dart, repositories/work_schedules_repository.dart, usecases/get_work_schedule_usecase.dart, usecases/get_work_schedules_usecase.dart | contracts, use cases |
| data | datasources/remote/work_schedules_remote_data_source.dart, models/schedule_line_model.dart, models/work_schedule_model.dart, repositories/work_schedules_repository_impl.dart | HTTP and parsing |
| presentation | blocs/work_schedule_list/work_schedule_list_bloc.dart, cubits/work_schedule_details/work_schedule_details_cubit.dart, cubits/work_schedule_details/work_schedule_details_state.dart, mappers/work_schedule_active_filters.dart, mappers/work_schedule_view_mapper.dart, screens/work_schedule_details_screen.dart, screens/work_schedule_list_screen.dart, view_models/work_schedule_view_model.dart, widgets/work_schedule_card.dart, widgets/work_schedule_card_skeleton.dart, widgets/work_schedule_details_skeleton.dart, widgets/work_schedule_details_view.dart, widgets/work_schedule_line_row.dart | state holders, screens, cards, filters, skeletons, details |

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
`WorkScheduleListBloc` is a Bloc (debounced search); `WorkScheduleDetailsCubit` for one schedule. Holders: `WorkScheduleListBloc`, `WorkScheduleDetailsCubit`. UI: `WorkScheduleListBloc`, `WorkScheduleDetailsCubit`.

## 8. Dependencies
- Depends on (core): core/network, core/errors, core/constants, core/helpers, core/utils, core/di, core/paging
- Depends on (features): none
- Used by (features): none yet
- DI file: `core/di/hr_work_schedules_injection.dart`

## 9. Localization
Strings live under `hr.workSchedules.*` and the shared `hr.common.*`.

## 10. Business rules & edge cases
Weekday numbering follows the API (Saturday first). Times show as `HH:mm`. The list card shows hours per week and how many employees use the schedule.
- Every long list is paginated: a failed next page keeps the loaded items and shows the error with Retry under them.
Weekday numbering is Saturday = 0. Line times are wall-clock strings in the schedule timezone.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
None known.

## 13. Changelog
- 2026-12-20 — Added the UI: screens, cards, filters, skeletons and routes.
- 2026-12-16 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection; no UI.
