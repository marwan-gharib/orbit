# HR Recruitment Jobs

> Last verified: 2026-12-20
> Path: `lib/features/hr_recruitment_jobs/`

## 1. Purpose
Read-only job openings, paginated.

## 2. Screens & routes
`/hr/recruitment-jobs` list (search, status chips); a job opens in a bottom sheet with a button to its applicants.

## 3. File map
| Layer | Key files (relative to layer folder) | Responsibility |
|-------|--------------------------------------|----------------|
| domain | entities/recruitment_job_entity.dart, entities/recruitment_job_enums.dart, params/get_recruitment_jobs_params.dart, params/recruitment_jobs_filter.dart, repositories/recruitment_jobs_repository.dart, usecases/get_recruitment_jobs_usecase.dart | contracts, use cases |
| data | datasources/remote/recruitment_jobs_remote_data_source.dart, models/recruitment_job_model.dart, models/recruitment_job_wire.dart, repositories/recruitment_jobs_repository_impl.dart | HTTP and parsing |
| presentation | blocs/recruitment_job_list/recruitment_job_list_bloc.dart, mappers/recruitment_job_active_filters.dart, mappers/recruitment_job_labels.dart, mappers/recruitment_job_view_mapper.dart, screens/recruitment_job_list_screen.dart, view_models/recruitment_job_view_model.dart, widgets/recruitment_job_card.dart, widgets/recruitment_job_card_skeleton.dart, widgets/recruitment_job_detail_sheet.dart | state holders, screens, cards, filters, skeletons, details |

## 4. Entities & models
`RecruitmentJobEntity`. Each has a matching `...Model` in `data/models/`.

## 5. Use cases
- `GetRecruitmentJobsUseCase`

## 6. API & storage
| Endpoint | Method | Cache policy |
|----------|--------|--------------|
| `Endpoints.hrRecruitmentJobs` | GET | none |

## 7. State
`RecruitmentJobListBloc` is a Bloc (debounced title search). Holders: `RecruitmentJobListBloc`. UI: `RecruitmentJobListBloc`.

## 8. Dependencies
- Depends on (core): core/network, core/errors, core/constants, core/helpers, core/utils, core/di, core/paging
- Depends on (features): none
- Used by (features): none yet
- DI file: `core/di/hr_recruitment_jobs_injection.dart`

## 9. Localization
Strings live under `hr.recruitmentJobs.*` and the shared `hr.common.*`.

## 10. Business rules & edge cases
The applicants button opens `/hr/applicants?jobId=&jobTitle=`.
- Every long list is paginated: a failed next page keeps the loaded items and shows the error with Retry under them.
Status: draft, open, closed, cancelled; anything else is `unknown`.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
None known.

## 13. Changelog
- 2026-12-20 — Added the UI: screens, cards, filters, skeletons and routes.
- 2026-12-16 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection; no UI.
