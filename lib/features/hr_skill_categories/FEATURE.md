# HR Skill Categories

> Last verified: 2026-12-15
> Path: `lib/features/hr_skill_categories/`

## 1. Purpose
Read-only list of the skill categories used to group skills in the HR module.

## 2. Screens & routes
- `/hr/skill-categories` — `SkillCategoryListScreen`: name search (as you type, debounced), paginated list; tapping a category opens `/hr/skills?categoryId=…&categoryName=…`.

## 3. File map
| Layer | Key files (relative to feature root) | Responsibility |
|-------|--------------------------------------|----------------|
| presentation | blocs/skill_category_list/skill_category_list_bloc.dart | list holder over `PagedListBloc` |
| domain | entities/skill_category_entity.dart, repositories/skill_categories_repository.dart, usecases/get_skill_categories_usecase.dart, params/skill_categories_filter.dart + get_skill_categories_params.dart | contract and use case |
| data | datasources/remote/skill_categories_remote_data_source.dart, models/skill_category_model.dart, repositories/skill_categories_repository_impl.dart | HTTP, parsing, error mapping |
| presentation (UI) | screens/skill_category_list_screen.dart; widgets/skill_category_card(+_skeleton); mappers/skill_category_view_mapper; view_models/skill_category_view_model | screen and skeleton |

## 4. Entities & models
| Entity | Key fields | Model (data) | Notes |
|--------|------------|--------------|-------|
| `SkillCategoryEntity` | id, name, description | `SkillCategoryModel` | `description` may be blank |

## 5. Use cases
| UseCase | Input | Output | Business rule (if any) |
|---------|-------|--------|------------------------|
| `GetSkillCategoriesUseCase` | `GetSkillCategoriesParams(filter, page, pageSize)` | `ApiResult<PagedResult<SkillCategoryEntity>>` | none |

## 6. API & storage
| Endpoint / key | Method | Used by (datasource method) | Cache policy |
|----------------|--------|-----------------------------|--------------|
| `Endpoints.hrSkillCategories` (no trailing slash) | GET | `SkillCategoriesRemoteDataSource.getSkillCategories` | none (always fetched) |

## 7. State
- Bloc: `SkillCategoryListBloc` — Bloc (reason: debounced search-as-you-type; extends `PagedListBloc`)
- States: core `PagedListState`: `Initial`, `Loading`, `Success(items, hasMore, nextPage, totalItems, isLoadingMore, loadMoreFailure)`, `Empty`, `Error(Failure)`
- Transitions: `load([filter])` / `applyFilter` → `Loading` → `Success`/`Empty`/`Error`; `loadMore()` → `Success(isLoadingMore)` → `Success`; `refresh()` keeps a shown list until the new page arrives
- Pagination: page number, `AppConsts.hrListPageSize`, `hasMore` from the backend `next`

## 8. Dependencies
- Depends on (core): core/widgets (lists and details kits), core/animations, core/router (HrRouteLocations), core/i18n, core/network (BaseApiClient), core/errors (ErrorMapper), core/constants (Endpoints, ApiKeys, HrApiKeys, HrWireValues, AppConsts), core/helpers (JsonReader, QueryParams, PagedEnvelope), core/utils (ApiResult, PagedResult, PagedResultMapping), core/paging, core/di
- Depends on (features): none (referenced by id only)
- Used by (features): none yet (`hr_skills` filters by category id)
- DI file: `core/di/hr_skill_categories_injection.dart`

## 9. Localization
Strings live under `hr.skillCategories.*` and `hr.common.*`.

## 10. Business rules & edge cases
- Filters are exact match; an unset filter is not sent. Filter objects are immutable values: the UI phase builds a new one per change.
- Permissions are not applied yet: the backend returns all HR data to every user; role-based visibility is a later phase.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
- none

## 13. Changelog
- 2026-11-29 — UI added: skill category list with name search and skeletons.
- 2026-11-27 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection (part 1); no UI.
- 2026-12-15 — Name search runs as you type; SkillCategoryListCubit replaced by SkillCategoryListBloc.
