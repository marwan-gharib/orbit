# HR Dashboard

> Last verified: 2026-12-20
> Path: `lib/features/hr_dashboard/`

## 1. Purpose
The HR overview in one request: KPIs, attendance, attention counters, hires and exits, workforce mix, departments, payroll trend and hiring pipeline.

## 2. Screens & routes
No route of its own. `HrDashboardTab` is the first tab of the HR shell (`/hr`); the route table provides and loads `HrDashboardCubit` (DI-4).

Cards (each can be drawn several ways, chosen with chips): hero (headcount + attendance ring), KPI grid, KPI trends (line / bars / table), attendance (today: donut / bars / rings / list; trend: line / bars / table), needs attention (grid / list), hires & exits (bars / line / net / table), workforce mix (by employment type, gender, status or branch: donut / bars / list), headcount by department (list / bars / donut), payroll trend (line / bars / table), hiring pipeline (funnel / donut / bars / rings).

## 3. File map
| Layer | Key files (relative to layer folder) | Responsibility |
|-------|--------------------------------------|----------------|
| domain | entities/dashboard_attendance_breakdown_entity.dart, entities/dashboard_attendance_day_entity.dart, entities/dashboard_attendance_entity.dart, entities/dashboard_attendance_kpi_entity.dart, entities/dashboard_attention_entity.dart, entities/dashboard_bucket_entity.dart, entities/dashboard_department_headcount_entity.dart, entities/dashboard_headcount_kpi_entity.dart, entities/dashboard_hires_exits_entity.dart, entities/dashboard_hires_exits_totals_entity.dart, entities/dashboard_hiring_pipeline_entity.dart, entities/dashboard_kpis_entity.dart, entities/dashboard_overview_entity.dart, entities/dashboard_payroll_kpi_entity.dart, entities/dashboard_payroll_month_entity.dart, entities/dashboard_payroll_trend_entity.dart, entities/dashboard_turnover_kpi_entity.dart, entities/dashboard_workforce_mix_entity.dart, params/dashboard_filter.dart, repositories/hr_dashboard_repository.dart, usecases/get_hr_dashboard_usecase.dart | contracts, use cases |
| data | datasources/remote/hr_dashboard_remote_data_source.dart, models/dashboard_attendance_breakdown_model.dart, models/dashboard_attendance_day_model.dart, models/dashboard_attendance_kpi_model.dart, models/dashboard_attendance_model.dart, models/dashboard_attention_model.dart, models/dashboard_bucket_model.dart, models/dashboard_department_headcount_model.dart, models/dashboard_headcount_kpi_model.dart, models/dashboard_hires_exits_model.dart, models/dashboard_hires_exits_totals_model.dart, models/dashboard_hiring_pipeline_model.dart, models/dashboard_kpis_model.dart, models/dashboard_overview_model.dart, models/dashboard_payroll_kpi_model.dart, models/dashboard_payroll_month_model.dart, models/dashboard_payroll_trend_model.dart, models/dashboard_reader.dart, models/dashboard_turnover_kpi_model.dart, models/dashboard_workforce_mix_model.dart, repositories/hr_dashboard_repository_impl.dart | HTTP and parsing |
| presentation | constants/hr_dashboard_layout.dart, cubits/hr_dashboard/hr_dashboard_cubit.dart, cubits/hr_dashboard/hr_dashboard_state.dart, pure/chart_bucket.dart, pure/dashboard_branches.dart, pure/dashboard_insights.dart, widgets/cards/attention_tile.dart, widgets/cards/hr_attendance_card.dart, widgets/cards/hr_attention_card.dart, widgets/cards/hr_departments_card.dart, widgets/cards/hr_hero_card.dart, widgets/cards/hr_hires_exits_card.dart, widgets/cards/hr_kpi_card.dart, widgets/cards/hr_kpi_grid.dart, widgets/cards/hr_kpi_trends_card.dart, widgets/cards/hr_payroll_card.dart, widgets/cards/hr_pipeline_card.dart, widgets/cards/hr_workforce_card.dart, widgets/common/buckets_card_body.dart, widgets/common/empty_card_note.dart, widgets/common/hr_dashboard_section.dart, widgets/common/hr_delta_badge.dart, widgets/common/view_selector.dart, widgets/common/view_switcher.dart, widgets/hr_dashboard_refresh_notice.dart, widgets/hr_dashboard_tab.dart, widgets/hr_dashboard_view.dart, widgets/skeleton/hr_dashboard_skeleton.dart, widgets/skeleton/hr_skeleton_parts.dart, widgets/views/bucket_bars_view.dart, widgets/views/bucket_donut_view.dart, widgets/views/bucket_funnel_view.dart, widgets/views/bucket_ranking_view.dart, widgets/views/bucket_rings_view.dart, widgets/views/series_bars_view.dart, widgets/views/series_legend.dart, widgets/views/series_line_view.dart, widgets/views/series_table_view.dart | state holders, cards, views, filters, skeleton |

## 4. Entities & models
`DashboardAttendanceBreakdownEntity`, `DashboardAttendanceDayEntity`, `DashboardAttendanceEntity`, `DashboardAttendanceKpiEntity`, `DashboardAttentionEntity`, `DashboardBucketEntity`, `DashboardDepartmentHeadcountEntity`, `DashboardHeadcountKpiEntity`, `DashboardHiresExitsEntity`, `DashboardHiresExitsTotalsEntity`, `DashboardHiringPipelineEntity`, `DashboardKpisEntity`, `DashboardOverviewEntity`, `DashboardPayrollKpiEntity`, `DashboardPayrollMonthEntity`, `DashboardPayrollTrendEntity`, `DashboardTurnoverKpiEntity`, `DashboardWorkforceMixEntity`. Each has a matching `...Model` in `data/models/`.

## 5. Use cases
- `GetHrDashboardUseCase`

## 6. API & storage
| Endpoint | Method | Cache policy |
|----------|--------|--------------|
| `Endpoints.hrDashboard` | GET | none |

## 7. State
`HrDashboardCubit` (STATE-1: one request, no search). `HrDashboardLoading` shows the skeleton; `HrDashboardSuccess` carries the overview, the filter it was loaded with, `isRefreshing` and an optional `refreshFailure`. Changing the filter or pulling to refresh keeps the figures visible; if the reload fails the previous overview and filter stay and a dismissible notice appears (STATE-6: the newest request wins).

## 8. Dependencies
- Depends on (core): core/network, core/errors, core/constants, core/helpers, core/utils, core/di, core/widgets (charts, dashboard parts, filters, `AppCard`, `EmptyState`, `ErrorState`), core/animations, core/router (RoutePaths), core/i18n, core/theme, core/responsive
- Depends on (features): none
- Used by (features): none; the route table builds its tab for the HR shell
- DI file: `core/di/hr_dashboard_injection.dart`

## 9. Localization
Strings live under `hr.dashboard.*` and the shared `hr.common.*` (filters, apply, reset, clear date).

## 10. Business rules & edge cases
Filters shown at the top of the page: period (6 or 12 months) and branch (all branches or one); the other query options (days, date, currency) keep the server defaults. Payroll is summed in the chosen currency only; a note appears when other currencies exist.
- Attendance and turnover rates arrive as percentages (0..100), not fractions.
- The branch options come from the branch breakdown of an all-branches overview and are kept while one branch is selected.
- A series is drawn only when it has one value per label; otherwise the card shows "no data".
- Needs-attention tiles open Documents, Contracts, Appraisals (in progress) and Payrolls (drafts); registration requests have no screen yet.
- Skeleton: one placeholder per card in the same order and structure; placeholder widths are fractions of the card so nothing overflows.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
- View models and mappers are not needed: cards read entities directly.
- Registration requests have no screen, so that tile does nothing.

## 13. Changelog
- 2026-12-20 — Replaced the filter bar and sheet with an inline filter panel (period and branch).
- 2026-12-18 — Added the dashboard UI (cards with several views, filters, skeleton) and the refresh-keeps-data behavior.
- 2026-12-16 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection; no UI.
