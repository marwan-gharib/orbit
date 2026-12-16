# HR Dashboard

> Last verified: 2026-12-16
> Path: `lib/features/hr_dashboard/`

## 1. Purpose
The HR overview in one request: KPIs, attendance, attention counters, hires and exits, workforce mix, departments, payroll trend and hiring pipeline.

## 2. Screens & routes
None yet (UI is a later phase).

## 3. File map
| Layer | Key files (relative to layer folder) | Responsibility |
|-------|--------------------------------------|----------------|
| domain | entities/dashboard_attendance_breakdown_entity.dart, entities/dashboard_attendance_day_entity.dart, entities/dashboard_attendance_entity.dart, entities/dashboard_attendance_kpi_entity.dart, entities/dashboard_attention_entity.dart, entities/dashboard_bucket_entity.dart, entities/dashboard_department_headcount_entity.dart, entities/dashboard_headcount_kpi_entity.dart, entities/dashboard_hires_exits_entity.dart, entities/dashboard_hires_exits_totals_entity.dart, entities/dashboard_hiring_pipeline_entity.dart, entities/dashboard_kpis_entity.dart, entities/dashboard_overview_entity.dart, entities/dashboard_payroll_kpi_entity.dart, entities/dashboard_payroll_month_entity.dart, entities/dashboard_payroll_trend_entity.dart, entities/dashboard_turnover_kpi_entity.dart, entities/dashboard_workforce_mix_entity.dart, params/dashboard_filter.dart, repositories/hr_dashboard_repository.dart, usecases/get_hr_dashboard_usecase.dart | contracts, use cases |
| data | datasources/remote/hr_dashboard_remote_data_source.dart, models/dashboard_attendance_breakdown_model.dart, models/dashboard_attendance_day_model.dart, models/dashboard_attendance_kpi_model.dart, models/dashboard_attendance_model.dart, models/dashboard_attention_model.dart, models/dashboard_bucket_model.dart, models/dashboard_department_headcount_model.dart, models/dashboard_headcount_kpi_model.dart, models/dashboard_hires_exits_model.dart, models/dashboard_hires_exits_totals_model.dart, models/dashboard_hiring_pipeline_model.dart, models/dashboard_kpis_model.dart, models/dashboard_overview_model.dart, models/dashboard_payroll_kpi_model.dart, models/dashboard_payroll_month_model.dart, models/dashboard_payroll_trend_model.dart, models/dashboard_reader.dart, models/dashboard_turnover_kpi_model.dart, models/dashboard_workforce_mix_model.dart, repositories/hr_dashboard_repository_impl.dart | HTTP and parsing |
| presentation | cubits/hr_dashboard/hr_dashboard_cubit.dart, cubits/hr_dashboard/hr_dashboard_state.dart | state holders |

## 4. Entities & models
`DashboardAttendanceBreakdownEntity`, `DashboardAttendanceDayEntity`, `DashboardAttendanceEntity`, `DashboardAttendanceKpiEntity`, `DashboardAttentionEntity`, `DashboardBucketEntity`, `DashboardDepartmentHeadcountEntity`, `DashboardHeadcountKpiEntity`, `DashboardHiresExitsEntity`, `DashboardHiresExitsTotalsEntity`, `DashboardHiringPipelineEntity`, `DashboardKpisEntity`, `DashboardOverviewEntity`, `DashboardPayrollKpiEntity`, `DashboardPayrollMonthEntity`, `DashboardPayrollTrendEntity`, `DashboardTurnoverKpiEntity`, `DashboardWorkforceMixEntity`. Each has a matching `...Model` in `data/models/`.

## 5. Use cases
- `GetHrDashboardUseCase`

## 6. API & storage
| Endpoint | Method | Cache policy |
|----------|--------|--------------|
| `Endpoints.hrDashboard` | GET | none |

## 7. State
`HrDashboardCubit`; a failed refresh keeps the previous overview. Holders: `HrDashboardCubit`.

## 8. Dependencies
- Depends on (core): core/network, core/errors, core/constants, core/helpers, core/utils, core/di
- Depends on (features): none
- Used by (features): none yet
- DI file: `core/di/hr_dashboard_injection.dart`

## 9. Localization
None yet (no UI).

## 10. Business rules & edge cases
Options: range (6/12 months), days (1–31), branch id, date, currency. Payroll is summed in the chosen currency only.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
UI, view models and mappers are not built.

## 13. Changelog
- 2026-12-16 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection; no UI.
