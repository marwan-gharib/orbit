# HR Skills

> Last verified: 2026-12-15
> Path: `lib/features/hr_skills/`

## 1. Purpose
Read-only catalog of HR skills, each tied to a skill category.

## 2. Screens & routes
- `/hr/skills` (query `categoryId`, `categoryName`) — `SkillListScreen`: name search (as you type, debounced), a removable category chip when opened from a category, paginated list; tapping a skill opens `/hr/employee-skills?skillId=…` (who has it).

## 3. File map
| Layer | Key files (relative to feature root) | Responsibility |
|-------|--------------------------------------|----------------|
| presentation | blocs/skill_list/skill_list_bloc.dart | list holder over `PagedListBloc` |
| domain | entities/skill_entity.dart, repositories/skills_repository.dart, usecases/get_skills_usecase.dart, params/skills_filter.dart + get_skills_params.dart | contract and use case |
| data | datasources/remote/skills_remote_data_source.dart, models/skill_model.dart, repositories/skills_repository_impl.dart | HTTP, parsing, error mapping |
| presentation (UI) | screens/skill_list_screen.dart; widgets/skill_card(+_skeleton); mappers/skill_view_mapper; view_models/skill_view_model | screen and skeleton |

## 4. Entities & models
| Entity | Key fields | Model (data) | Notes |
|--------|------------|--------------|-------|
| `SkillEntity` | id, categoryId, categoryName, name | `SkillModel` | category name is denormalized by the backend |

## 5. Use cases
| UseCase | Input | Output | Business rule (if any) |
|---------|-------|--------|------------------------|
| `GetSkillsUseCase` | `GetSkillsParams(filter, page, pageSize)` | `ApiResult<PagedResult<SkillEntity>>` | none |

## 6. API & storage
| Endpoint / key | Method | Used by (datasource method) | Cache policy |
|----------------|--------|-----------------------------|--------------|
| `Endpoints.hrSkills` (no trailing slash) | GET | `SkillsRemoteDataSource.getSkills` | none (always fetched) |

## 7. State
- Bloc: `SkillListBloc` — Bloc (reason: debounced search-as-you-type; extends `PagedListBloc`)
- States: core `PagedListState` (`Initial`, `Loading`, `Success`, `Empty`, `Error`)
- Transitions: `load([filter])` / `applyFilter` / `loadMore` / `refresh` as in the base class
- Pagination: page number, `AppConsts.hrListPageSize`, `hasMore` from `next`

## 8. Dependencies
- Depends on (core): core/widgets (lists and details kits), core/animations, core/router (HrRouteLocations), core/i18n, core/network (BaseApiClient), core/errors (ErrorMapper), core/constants (Endpoints, ApiKeys, HrApiKeys, HrWireValues, AppConsts), core/helpers (JsonReader, QueryParams, PagedEnvelope), core/utils (ApiResult, PagedResult, PagedResultMapping), core/paging, core/di
- Depends on (features): none (the category is a plain id filter, no import from `hr_skill_categories`)
- Used by (features): none yet (`hr_employee_skills` references `skill_id`)
- DI file: `core/di/hr_skills_injection.dart`

## 9. Localization
Strings live under `hr.skills.*` and `hr.common.*`.

## 10. Business rules & edge cases
- Filters are exact match; an unset filter is not sent. Filter objects are immutable values: the UI phase builds a new one per change.
- Permissions are not applied yet: the backend returns all HR data to every user; role-based visibility is a later phase.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
- none

## 13. Changelog
- 2026-12-01 — Tapping a skill opens the employee skills list for that skill.
- 2026-11-29 — UI added: skill list with name search, category chip and skeletons.
- 2026-11-27 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection (part 1); no UI.
- 2026-12-15 — Name search runs as you type; SkillListCubit replaced by SkillListBloc.
