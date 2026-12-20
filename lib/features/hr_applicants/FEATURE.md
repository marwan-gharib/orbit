# HR Applicants

> Last verified: 2026-12-20
> Path: `lib/features/hr_applicants/`

## 1. Purpose
Recruitment applicants: paginated list and CV download.

## 2. Screens & routes
`/hr/applicants` list (search, stage chips, interview dates; optional `jobId` scope); an applicant opens in a bottom sheet with the CV download.

## 3. File map
| Layer | Key files (relative to layer folder) | Responsibility |
|-------|--------------------------------------|----------------|
| domain | entities/applicant_entity.dart, entities/applicant_enums.dart, entities/downloaded_cv_entity.dart, params/applicants_filter.dart, params/download_cv_params.dart, params/get_applicants_params.dart, repositories/applicant_cv_repository.dart, repositories/applicants_repository.dart, usecases/download_cv_usecase.dart, usecases/get_applicants_usecase.dart, usecases/open_cv_usecase.dart, usecases/share_cv_usecase.dart | contracts, use cases |
| data | datasources/remote/applicant_cv_remote_data_source.dart, datasources/remote/applicants_remote_data_source.dart, models/applicant_model.dart, models/applicant_wire.dart, repositories/applicant_cv_repository_impl.dart, repositories/applicants_repository_impl.dart | HTTP and parsing |
| presentation | blocs/applicant_list/applicant_list_bloc.dart, cubits/cv_download/cv_download_cubit.dart, cubits/cv_download/cv_download_state.dart, mappers/applicant_active_filters.dart, mappers/applicant_labels.dart, mappers/applicant_view_mapper.dart, screens/applicant_list_screen.dart, view_models/applicant_view_model.dart, widgets/applicant_card.dart, widgets/applicant_card_skeleton.dart, widgets/applicant_cv_action.dart, widgets/applicant_cv_listener.dart, widgets/applicant_detail_sheet.dart, widgets/applicant_filter_sheet.dart | state holders, screens, cards, filters, skeletons, details |

## 4. Entities & models
`ApplicantEntity`, `DownloadedCvEntity`. Each has a matching `...Model` in `data/models/`.

## 5. Use cases
- `DownloadCvUseCase`
- `GetApplicantsUseCase`
- `OpenCvUseCase`
- `ShareCvUseCase`

## 6. API & storage
| Endpoint | Method | Cache policy |
|----------|--------|--------------|
| `Endpoints.hrApplicants` | GET | none |
| `Endpoints.hrApplicantCv` | GET (binary) | none |

## 7. State
`ApplicantListBloc` (debounced search); `CvDownloadCubit` for download, open and share. Holders: `ApplicantListBloc`, `CvDownloadCubit`. UI: `ApplicantListBloc`, `CvDownloadCubit`.

## 8. Dependencies
- Depends on (core): core/network, core/errors, core/constants, core/helpers, core/utils, core/di, core/paging, core/services
- Depends on (features): none
- Used by (features): none yet
- DI file: `core/di/hr_applicants_injection.dart`

## 9. Localization
Strings live under `hr.applicants.*` and the shared `hr.common.*`.

## 10. Business rules & edge cases
The CV downloads into the app's private folder and opens with the app the system picks; failures show a snackbar. Applicants are personal data: contact details can be copied. There is no single-applicant screen (no endpoint sample).
- Every long list is paginated: a failed next page keeps the loaded items and shows the error with Retry under them.
Stage: new, screening, interview, offer, hired, refused. No single-applicant call yet: the collection has no sample of its response. Contact details and CVs are personal data.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
None known.

## 13. Changelog
- 2026-12-20 — Added the UI: screens, cards, filters, skeletons and routes.
- 2026-12-16 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection; no UI.
