# HR UI, stages 2 and 3 — what changed and what to check

Adds the UI of Attendance, Employee skills, Contracts, Documents (with download) and Career history, the related-records links on employee details, and the full HR route table and hub. Builds on stage 1.

## Apply it
1. Unzip over the project root. `assets/i18n/en.i18n.json` is your file plus the `hr` block (now with all HR strings): run `dart run slang`.
2. `flutter pub get`: two packages were added to `pubspec.yaml` (`open_filex ^4.7.0`, `share_plus ^11.0.0`). Run `flutter pub upgrade share_plus` if you want its latest release (the code uses the `SharePlus.instance.share(ShareParams(...))` API).
3. Platform setup I could not see (no `android/` or `ios/` in the zip): read the `open_filex` and `share_plus` READMEs for any `AndroidManifest.xml` / `Info.plist` entries. Downloads live in the app's private documents folder, so no storage permission is needed.
4. Merge `testers_release_note.hr_stage2_3.txt` into `testers_release_note.txt` (and delete the stage 1 snippet).
5. `dart format .`, `flutter analyze`, your rules script.

## How it was checked (and what was not)
- Checked: all new code was analyzed against the real Flutter framework, `flutter_bloc`, `provider`, `go_router` and `slang` runtime with a stricter lint set than `flutter_lints`: no issues. `open_filex` and `share_plus` were checked against minimal stand-ins of their public API (the real packages cannot be fetched here), so confirm those two files compile after `pub get`: `core/services/file_opener_service_impl.dart`, `file_share_service_impl.dart`.
- Not checked: running the app (no device, no render). Overflow protection is by construction as in stage 1 (every Text in a Row is `Expanded`/`Flexible` with ellipsis or wraps, lists and sheets scroll, skeleton text heights follow the text style and font scale), but please still try a small phone, the largest font scale and landscape. The download itself (streaming, progress, cancel, open/share) was not run against the backend or on a device. No tests (by request).

## Shared code changed
| File | Change |
|------|--------|
| `pubspec.yaml` | `open_filex`, `share_plus` |
| `lib/core/di/core_module.dart` | registers `FileOpenerService`, `FileShareService` |
| `lib/core/constants/app_consts.dart` | `hrDocumentExpirySoonDays` |
| `lib/core/router/route_paths.dart`, `route_names.dart`, `hr_route_locations.dart`, `hr_routes.dart` | routes and locations for the new screens |
| `lib/core/paging/*` | `PagedListBloc.refreshAndWait()` (pull-to-refresh waits for the reload) |
| `lib/core/widgets/lists/*`, `details/*` | `ListScreenLayout`, `DetailsScreenLayout`, `ListSearchFilterBar`, `FilterDateRangeFields`, `LinkRow` (+ skeleton); `InfoRow` copies a masked value only after it is revealed |
| `docs/CORE_MAP.md`, `docs/FEATURES_INDEX.md`, each `FEATURE.md` | updated |

New core files: `core/services/file_opener_service(.dart/_impl.dart)`, `file_share_service(.dart/_impl.dart)`.

## UX decisions I made
- Attendance: a day strip (previous / next, tap the date to pick, "Today", "All dates"); today by default for the whole company, all dates when opened for one employee (the backend filters one exact date).
- Employee scope: lists opened from an employee (or a skill) get a removable chip; the id filters, the name only labels the chip.
- Wage and national id stay hidden until revealed, and a hidden value cannot be copied. The list cards do not show wages.
- Documents: expiry badge (expired / expires in N days within 30 days / valid until / no expiry); one download at a time; progress bar under the row; a "Document saved" sheet with Open and Share, and the reason shown inside it if opening fails.
- A failed refresh keeps the list and shows a banner; a failed next page keeps the list and shows the error with Retry under the last item.

## Known limits
- Employee names on attendance and employee skills are resolved one request per unknown employee the first time (the directory cannot filter by several ids); they are cached afterwards.
- Quick call / email actions are not included (they need a small use case around `UrlLauncherService`).
- `StatusBadge` (core) has English semantic words hard-coded in its accessibility label; I did not touch existing core widgets for that.
