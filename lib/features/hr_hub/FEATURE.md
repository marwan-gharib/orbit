# HR Hub

> Last verified: 2026-11-29
> Path: `lib/features/hr_hub/`

## 1. Purpose
Entry screen of the HR module: a header and one card per HR section. It only navigates (by route path); it has no data of its own.

## 2. Screens & routes
- `/hr` — `HrHubScreen`: header card and a card per section (Employees, Attendance, Contracts, Documents, Career history, Skill categories, Skills, Employee skills).
- `HrInvalidRouteScreen` — shown by the HR route table when an id in a link is not a number.

## 3. File map
| Layer | Key files (relative to feature root) | Responsibility |
|-------|--------------------------------------|----------------|
| presentation | screens/hr_hub_screen.dart, screens/hr_invalid_route_screen.dart, widgets/hr_section_card.dart | hub and section card |

## 4. Entities & models
None.

## 5. Use cases
None.

## 6. API & storage
None.

## 7. State
Stateless; no Cubit.

## 8. Dependencies
- Depends on (core): core/widgets, core/animations, core/router (RoutePaths), core/i18n, core/theme, core/responsive
- Depends on (features): none (links to the other HR sections by route path only)
- Used by (features): none; opened from the temporary Home entry
- DI file: none

## 9. Localization
Strings live under `hr.hub.*` and `hr.common.*`.

## 10. Business rules & edge cases
- The section list is a plain list in the screen; a new HR section adds one entry and one route.
- Text wraps or clips (title 2 lines, description 3 lines) so cards fit any width and font scale.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request).

## 12. Known issues / TODO
- none

## 13. Changelog
- 2026-12-01 — Added Attendance, Contracts, Documents, Career history and Employee skills sections.
- 2026-11-29 — Created with the Employees, Skill categories and Skills sections.
