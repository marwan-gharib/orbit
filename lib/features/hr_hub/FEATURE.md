# HR Hub

> Last verified: 2026-12-18
> Path: `lib/features/hr_hub/`

## 1. Purpose
Entry of the HR module: a tabbed shell (Dashboard, People, Time, Talent & pay) with a floating navigation bar. The section tabs list one card per HR section and only navigate (by route path); the Dashboard tab is supplied by the route.

## 2. Screens & routes
- `/hr` — `HrShell`: four tabs kept alive. People: Employees, Contracts, Documents, Departments, Job positions, Career history, Skill categories, Skills, Employee skills. Time: Attendance, Leave, Work schedules, Public holidays. Talent & pay: Recruitment jobs, Applicants, Appraisals, Payrolls. Dashboard: the tab passed in by the route.
- `HrInvalidRouteScreen` — shown by the HR route table when an id in a link is not a number.

## 3. File map
| Layer | Key files (relative to feature root) | Responsibility |
|-------|--------------------------------------|----------------|
| presentation | widgets/hr_shell.dart, widgets/hr_shell_sections.dart, widgets/hr_sections_tab.dart, widgets/hr_tab_header.dart, widgets/hr_section.dart, widgets/hr_section_card.dart, screens/hr_invalid_route_screen.dart, constants/hr_shell_layout.dart | shell, section tabs, header, section model and card |

## 4. Entities & models
None.

## 5. Use cases
None.

## 6. API & storage
None.

## 7. State
None of its own. The shell owns a `TabController` and whether the bar is visible; the dashboard cubit is provided by the route (DI-4).

## 8. Dependencies
- Depends on (core): core/widgets, core/animations, core/router (RoutePaths), core/i18n, core/theme, core/responsive
- Depends on (features): none (links to the other HR sections by route path only; the dashboard tab arrives as a constructor widget)
- Used by (features): none; opened from the temporary Home entry
- DI file: none

## 9. Localization
Strings live under `hr.hub.*`, `hr.shell.*` and `hr.common.*`.

## 10. Business rules & edge cases
- Each tab's section list lives in `HrShellSections`; a new HR section adds one entry to a tab and one route.
- The bar hides on downward scroll and returns on upward scroll or when a tab is tapped.
- Text wraps or clips (title 2 lines, description 3 lines) so cards fit any width and font scale.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request).

## 12. Known issues / TODO
- none

## 13. Changelog
- 2026-12-20 — Added the remaining HR sections to the tabs (departments, job positions, leave, schedules, holidays, recruitment, applicants, appraisals, payrolls).
- 2026-12-18 — Replaced the hub screen with the tabbed shell (Dashboard, People, Time, Talent & pay).
- 2026-12-01 — Added Attendance, Contracts, Documents, Career history and Employee skills sections.
- 2026-11-29 — Created with the Employees, Skill categories and Skills sections.
