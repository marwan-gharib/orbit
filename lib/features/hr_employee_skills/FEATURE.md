# HR Employee Skills

> Last verified: 2026-12-15
> Path: `lib/features/hr_employee_skills/`

## 1. Purpose
Read-only list of the skills each employee has, with proficiency level and years of experience.

## 2. Screens & routes
- `/hr/employee-skills` (query `employeeId`, `employeeName`, `skillId`, `skillName`) — `EmployeeSkillListScreen`: level chip row (All first) with a years-of-experience counter beside it, chips for the employee / skill the list was opened for, paginated list with a level progress bar.

## 3. File map
| Layer | Key files (relative to feature root) | Responsibility |
|-------|--------------------------------------|----------------|
| presentation | cubits/employee_skill_list/employee_skill_list_cubit.dart | list holder over `PagedListCubit` |
| domain | entities/employee_skill_entity.dart + skill_level.dart, repositories/employee_skills_repository.dart, usecases/get_employee_skills_usecase.dart, params/employee_skills_filter.dart + get_employee_skills_params.dart | contract, use case, name enrichment |
| data | datasources/remote/employee_skills_remote_data_source.dart, models/employee_skill_model.dart + employee_skill_wire.dart, repositories/employee_skills_repository_impl.dart | HTTP, parsing, enum mapping |
| presentation (UI) | screens/employee_skill_list_screen.dart; widgets/employee_skill_card(+_skeleton), employee_skill_filter_bar, employee_skill_years_counter; mappers/employee_skill_view_mapper, employee_skill_labels, employee_skill_active_filters; view_models/employee_skill_view_model | screen and skeleton |

## 4. Entities & models
| Entity | Key fields | Model (data) | Notes |
|--------|------------|--------------|-------|
| `EmployeeSkillEntity` | id, employeeId, skillId, skillName, skillCategoryName, level (`SkillLevel`), yearsExperience, employeeName? | `EmployeeSkillModel` | `employeeName` is filled by the use case, not the backend |
| `SkillLevel` | beginner, intermediate, advanced, expert, unknown | `EmployeeSkillWire` | wire value is an int 1–4 |

## 5. Use cases
| UseCase | Input | Output | Business rule (if any) |
|---------|-------|--------|------------------------|
| `GetEmployeeSkillsUseCase` | `GetEmployeeSkillsParams(filter, page, pageSize)` | `ApiResult<PagedResult<EmployeeSkillEntity>>` | after the page loads, names are resolved through `EmployeeNameProvider` (best effort: a failed lookup leaves `employeeName` null and never fails the page) |

## 6. API & storage
| Endpoint / key | Method | Used by (datasource method) | Cache policy |
|----------------|--------|-----------------------------|--------------|
| `Endpoints.hrEmployeeSkills` (no trailing slash) | GET | `EmployeeSkillsRemoteDataSource.getEmployeeSkills` | none (names are cached by the provider) |

## 7. State
- Cubit: `EmployeeSkillListCubit` — Cubit (reason: filters but no search-as-you-type; extends `PagedListCubit`)
- States: core `PagedListState`
- Transitions: as in the base class; names arrive inside the loaded page
- Pagination: page number, `AppConsts.hrListPageSize`, `hasMore` from `next`

## 8. Dependencies
- Depends on (core): core/widgets (lists and details kits), core/animations, core/router (HrRouteLocations), core/i18n, core/network (BaseApiClient), core/errors (ErrorMapper), core/constants (Endpoints, ApiKeys, HrApiKeys, HrWireValues, AppConsts), core/helpers (JsonReader, QueryParams, PagedEnvelope), core/utils (ApiResult, PagedResult, PagedResultMapping), core/paging, core/di, core/services (EmployeeNameProvider)
- Depends on (features): none directly: names come through the core `EmployeeNameProvider` (implemented by `hr_employees`)
- Used by (features): none yet
- DI file: `core/di/hr_employee_skills_injection.dart`

## 9. Localization
Strings live under `hr.employeeSkills.*` and `hr.common.*`; new keys `hr.common.all` and `hr.employeeSkills.filter.yearsAny / yearsDecrease / yearsIncrease`.

## 10. Business rules & edge cases
- Level filter is an integer on the wire (1 Beginner to 4 Expert); the entity uses `SkillLevel`, unknown levels map to `unknown`.
- The result order is not documented by the backend.
- Filters are exact match; an unset filter is not sent. Filter objects are immutable values: the UI phase builds a new one per change.
- Permissions are not applied yet: the backend returns all HR data to every user; role-based visibility is a later phase.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
- Backend now returns the standard page envelope for this endpoint (it did not at first); no wrapper handling remains.

## 13. Changelog
- 2026-12-01 — UI added: employee skills list with level / years filters and skeletons.
- 2026-11-27 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection (part 1); no UI.
- 2026-12-15 — Filter sheet removed: level is a scrollable chip row and years of experience a counter (− / value / +, "Any" when off).
