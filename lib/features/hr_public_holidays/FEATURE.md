# HR Public Holidays

> Last verified: 2026-12-20
> Path: `lib/features/hr_public_holidays/`

## 1. Purpose
Public holidays: paginated list, one holiday, and the whole-year view.

## 2. Screens & routes
`/hr/public-holidays` list (search, type and date filters); `/hr/public-holidays/:id` details; `/hr/public-holidays-year?year=` all holidays of a year with year arrows.

## 3. File map
| Layer | Key files (relative to layer folder) | Responsibility |
|-------|--------------------------------------|----------------|
| domain | entities/public_holiday_entity.dart, params/get_public_holidays_params.dart, params/holidays_year_filter.dart, params/public_holidays_filter.dart, repositories/holidays_year_repository.dart, repositories/public_holidays_repository.dart, usecases/get_holidays_for_year_usecase.dart, usecases/get_public_holiday_usecase.dart, usecases/get_public_holidays_usecase.dart | contracts, use cases |
| data | datasources/remote/holidays_year_remote_data_source.dart, datasources/remote/public_holidays_remote_data_source.dart, models/public_holiday_model.dart, repositories/holidays_year_repository_impl.dart, repositories/public_holidays_repository_impl.dart | HTTP and parsing |
| presentation | blocs/public_holiday_list/public_holiday_list_bloc.dart, cubits/holidays_year/holidays_year_cubit.dart, cubits/holidays_year/holidays_year_state.dart, cubits/public_holiday_details/public_holiday_details_cubit.dart, cubits/public_holiday_details/public_holiday_details_state.dart, mappers/public_holiday_active_filters.dart, mappers/public_holiday_view_mapper.dart, screens/public_holiday_details_screen.dart, screens/public_holiday_list_screen.dart, screens/public_holidays_year_screen.dart, view_models/public_holiday_view_model.dart, widgets/public_holiday_card.dart, widgets/public_holiday_card_skeleton.dart, widgets/public_holiday_details_skeleton.dart, widgets/public_holiday_details_view.dart, widgets/public_holiday_filter_sheet.dart | state holders, screens, cards, filters, skeletons, details |

## 4. Entities & models
`PublicHolidayEntity`. Each has a matching `...Model` in `data/models/`.

## 5. Use cases
- `GetHolidaysForYearUseCase`
- `GetPublicHolidayUseCase`
- `GetPublicHolidaysUseCase`

## 6. API & storage
| Endpoint | Method | Cache policy |
|----------|--------|--------------|
| `Endpoints.hrPublicHolidays` | GET | none |

## 7. State
`PublicHolidayListBloc` (debounced search); `HolidaysYearCubit` (not paginated) and `PublicHolidayDetailsCubit`. Holders: `PublicHolidayListBloc`, `HolidaysYearCubit`, `PublicHolidayDetailsCubit`. UI: `PublicHolidayListBloc`, `PublicHolidayDetailsCubit`, `HolidaysYearCubit`.

## 8. Dependencies
- Depends on (core): core/network, core/errors, core/constants, core/helpers, core/utils, core/di, core/paging
- Depends on (features): none
- Used by (features): none yet
- DI file: `core/di/hr_public_holidays_injection.dart`

## 9. Localization
Strings live under `hr.publicHolidays.*` and the shared `hr.common.*`.

## 10. Business rules & edge cases
The year view is not paginated and moves recurring holidays into the chosen year.
- Every long list is paginated: a failed next page keeps the loaded items and shows the error with Retry under them.
`occursOn` is set only by the year view, where recurring holidays are moved into that year.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
None known.

## 13. Changelog
- 2026-12-20 — Added the UI: screens, cards, filters, skeletons and routes.
- 2026-12-16 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection; no UI.
