# HR Appraisals

> Last verified: 2026-12-16
> Path: `lib/features/hr_appraisals/`

## 1. Purpose
Read-only performance appraisals: paginated list and single appraisal.

## 2. Screens & routes
None yet (UI is a later phase).

## 3. File map
| Layer | Key files (relative to layer folder) | Responsibility |
|-------|--------------------------------------|----------------|
| domain | entities/appraisal_entity.dart, entities/appraisal_enums.dart, params/appraisals_filter.dart, params/get_appraisals_params.dart, repositories/appraisals_repository.dart, usecases/get_appraisal_usecase.dart, usecases/get_appraisals_usecase.dart | contracts, use cases |
| data | datasources/remote/appraisals_remote_data_source.dart, models/appraisal_model.dart, models/appraisal_wire.dart, repositories/appraisals_repository_impl.dart | HTTP and parsing |
| presentation | cubits/appraisal_details/appraisal_details_cubit.dart, cubits/appraisal_details/appraisal_details_state.dart, cubits/appraisal_list/appraisal_list_cubit.dart | state holders |

## 4. Entities & models
`AppraisalEntity`. Each has a matching `...Model` in `data/models/`.

## 5. Use cases
- `GetAppraisalUseCase`
- `GetAppraisalsUseCase`

## 6. API & storage
| Endpoint | Method | Cache policy |
|----------|--------|--------------|
| `Endpoints.hrAppraisals` | GET | none |

## 7. State
`AppraisalListCubit` and `AppraisalDetailsCubit`. Holders: `AppraisalDetailsCubit`, `AppraisalListCubit`.

## 8. Dependencies
- Depends on (core): core/network, core/errors, core/constants, core/helpers, core/utils, core/di, core/paging, core/services
- Depends on (features): none
- Used by (features): none yet
- DI file: `core/di/hr_appraisals_injection.dart`

## 9. Localization
None yet (no UI).

## 10. Business rules & edge cases
Rating is 1 to 5, otherwise null. One appraisal is fetched through the list filtered by id. Names come from `EmployeeNameProvider`.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
UI, view models and mappers are not built.

## 13. Changelog
- 2026-12-16 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection; no UI.
