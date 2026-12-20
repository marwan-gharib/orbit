# HR Job Positions

> Last verified: 2026-12-20
> Path: `lib/features/hr_job_positions/`

## 1. Purpose
Read-only job positions, paginated.

## 2. Screens & routes
`/hr/job-positions` list (active chips); a position opens in a bottom sheet.

## 3. File map
| Layer | Key files (relative to layer folder) | Responsibility |
|-------|--------------------------------------|----------------|
| domain | entities/job_position_entity.dart, params/get_job_positions_params.dart, params/job_positions_filter.dart, repositories/job_positions_repository.dart, usecases/get_job_positions_usecase.dart | contracts, use cases |
| data | datasources/remote/job_positions_remote_data_source.dart, models/job_position_model.dart, repositories/job_positions_repository_impl.dart | HTTP and parsing |
| presentation | cubits/job_position_list/job_position_list_cubit.dart, mappers/job_position_active_filters.dart, mappers/job_position_view_mapper.dart, screens/job_position_list_screen.dart, view_models/job_position_view_model.dart, widgets/job_position_card.dart, widgets/job_position_card_skeleton.dart, widgets/job_position_detail_sheet.dart | state holders, screens, cards, filters, skeletons, details |

## 4. Entities & models
`JobPositionEntity`. Each has a matching `...Model` in `data/models/`.

## 5. Use cases
- `GetJobPositionsUseCase`

## 6. API & storage
| Endpoint | Method | Cache policy |
|----------|--------|--------------|
| `Endpoints.hrJobPositions` | GET | none |

## 7. State
`JobPositionListCubit` is a Cubit (exact filters, no search). Holders: `JobPositionListCubit`. UI: `JobPositionListCubit`.

## 8. Dependencies
- Depends on (core): core/network, core/errors, core/constants, core/helpers, core/utils, core/di, core/paging
- Depends on (features): none
- Used by (features): none yet
- DI file: `core/di/hr_job_positions_injection.dart`

## 9. Localization
Strings live under `hr.jobPositions.*` and the shared `hr.common.*`.

## 10. Business rules & edge cases
- Every long list is paginated: a failed next page keeps the loaded items and shows the error with Retry under them.
All filters are exact match.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
None known.

## 13. Changelog
- 2026-12-20 — Added the UI: screens, cards, filters, skeletons and routes.
- 2026-12-16 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection; no UI.
