# HR Public Holidays

> Last verified: 2026-12-16
> Path: `lib/features/hr_public_holidays/`

## 1. Purpose
Public holidays: paginated list, one holiday, and the whole-year view.

## 2. Screens & routes
None yet (UI is a later phase).

## 3. File map
| Layer | Key files (relative to layer folder) | Responsibility |
|-------|--------------------------------------|----------------|
| domain | entities/public_holiday_entity.dart, params/get_public_holidays_params.dart, params/holidays_year_filter.dart, params/public_holidays_filter.dart, repositories/holidays_year_repository.dart, repositories/public_holidays_repository.dart, usecases/get_holidays_for_year_usecase.dart, usecases/get_public_holiday_usecase.dart, usecases/get_public_holidays_usecase.dart | contracts, use cases |
| data | datasources/remote/holidays_year_remote_data_source.dart, datasources/remote/public_holidays_remote_data_source.dart, models/public_holiday_model.dart, repositories/holidays_year_repository_impl.dart, repositories/public_holidays_repository_impl.dart | HTTP and parsing |
| presentation | blocs/public_holiday_list/public_holiday_list_bloc.dart, cubits/holidays_year/holidays_year_cubit.dart, cubits/holidays_year/holidays_year_state.dart, cubits/public_holiday_details/public_holiday_details_cubit.dart, cubits/public_holiday_details/public_holiday_details_state.dart | state holders |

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
`PublicHolidayListBloc` (debounced search); `HolidaysYearCubit` (not paginated) and `PublicHolidayDetailsCubit`. Holders: `PublicHolidayListBloc`, `HolidaysYearCubit`, `PublicHolidayDetailsCubit`.

## 8. Dependencies
- Depends on (core): core/network, core/errors, core/constants, core/helpers, core/utils, core/di, core/paging
- Depends on (features): none
- Used by (features): none yet
- DI file: `core/di/hr_public_holidays_injection.dart`

## 9. Localization
None yet (no UI).

## 10. Business rules & edge cases
`occursOn` is set only by the year view, where recurring holidays are moved into that year.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
UI, view models and mappers are not built.

## 13. Changelog
- 2026-12-16 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection; no UI.
