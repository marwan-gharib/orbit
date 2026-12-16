# HR Job Positions

> Last verified: 2026-12-16
> Path: `lib/features/hr_job_positions/`

## 1. Purpose
Read-only job positions, paginated.

## 2. Screens & routes
None yet (UI is a later phase).

## 3. File map
| Layer | Key files (relative to layer folder) | Responsibility |
|-------|--------------------------------------|----------------|
| domain | entities/job_position_entity.dart, params/get_job_positions_params.dart, params/job_positions_filter.dart, repositories/job_positions_repository.dart, usecases/get_job_positions_usecase.dart | contracts, use cases |
| data | datasources/remote/job_positions_remote_data_source.dart, models/job_position_model.dart, repositories/job_positions_repository_impl.dart | HTTP and parsing |
| presentation | cubits/job_position_list/job_position_list_cubit.dart | state holders |

## 4. Entities & models
`JobPositionEntity`. Each has a matching `...Model` in `data/models/`.

## 5. Use cases
- `GetJobPositionsUseCase`

## 6. API & storage
| Endpoint | Method | Cache policy |
|----------|--------|--------------|
| `Endpoints.hrJobPositions` | GET | none |

## 7. State
`JobPositionListCubit` is a Cubit (exact filters, no search). Holders: `JobPositionListCubit`.

## 8. Dependencies
- Depends on (core): core/network, core/errors, core/constants, core/helpers, core/utils, core/di, core/paging
- Depends on (features): none
- Used by (features): none yet
- DI file: `core/di/hr_job_positions_injection.dart`

## 9. Localization
None yet (no UI).

## 10. Business rules & edge cases
All filters are exact match.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
UI, view models and mappers are not built.

## 13. Changelog
- 2026-12-16 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection; no UI.
