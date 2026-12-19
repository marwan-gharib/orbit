# Core Map

Read this before writing any code, in every layer (BASE-1), and before writing anything reusable (ARCH-4, UI-2). Keep it short: name, path, one-line use.
Update it whenever `core/` gains, loses, or changes a reusable piece (DOC-6).

## Constants (ARCH-10: the ONLY place string keys, paths, routes, assets live)
- `ApiKeys` — core/constants/api_keys.dart — JSON / request / header field names.
- `HrApiKeys` — core/constants/hr_api_keys.dart — wire field names, query filters and single-item wrappers of the HR module (names shared with other modules stay in `ApiKeys`).
- `HrOrgApiKeys`, `HrLeaveApiKeys`, `HrDashboardApiKeys` — core/constants/ — wire keys of the organisation/recruitment/payroll, leave and dashboard endpoints.
- `HrOrgWireValues` — core/constants/hr_org_wire_values.dart — enum values of the leave, recruitment, appraisal and payroll endpoints.
- `HrWireValues` — core/constants/hr_wire_values.dart — HR enum values exactly as the backend sends them (strings, plus the integer skill levels); domain enums stay free of wire text.
- `MimeTypes` — core/constants/mime_types.dart — MIME types recognized by downloads and the extension each one gets.
- `HttpHeaderNames` — core/constants/http_header_names.dart — lower-case response header names read by core (`content-disposition`, `content-type`).
- `Endpoints` — core/constants/endpoints.dart — API paths (HR: `authEmployees`, `hrSkillCategories`, `hrSkills`, `hrEmployeeSkills`, `hrAttendance`, `hrContracts`, `hrDocuments`, `hrDocumentDownload`, `hrEmployeeHistory`, `hrWorkSchedules`, `hrPublicHolidays`, `hrLeaveTypes`, `hrLeaveBalances`, `hrLeaveRequests`, `hrLeavePreview`, `hrDepartments`, `hrJobPositions`, `hrRecruitmentJobs`, `hrApplicants`, `hrApplicantCv`, `hrAppraisals`, `hrPayrolls`, `hrDashboard`).
- `Assets` — core/constants/assets.dart — asset paths (`OnboardingSvgs` holds the layered onboarding illustration SVGs).
- `AppLottieAssets` — core/constants/app_lottie_assets.dart — Lottie file paths (`assets/animations/`), consumed by `AppLottie`.
- `AppConsts` — core/constants/app_consts.dart — other shared constants (storage keys, env names, durations, CRM page size / search debounce, `firstPage`, HR list page size / search debounce / documents folder / name-lookup concurrency, download file-name limits).
- `DateFormats` — core/constants/date_formats.dart — wire date format patterns (`apiDate` `yyyy-MM-dd`).
- `HeroTags` — core/constants/hero_tags.dart — the prefix that namespaces every `AppHero` flight tag.
- `LogTags` — core/constants/log_tags.dart — `AppLogger` tags (`auth`), so a tag is never a literal at the call site.

## Network
- `BaseApiClient` — core/network/… — abstract HTTP client; its implementation and interceptors are the only `dio` importers. GET accepts a request body (`data`) for GET-with-body APIs; every verb takes typed `extra` (interceptor opt-outs).
- `BaseApiClient.downloadToFile` — core/network/base_api_client.dart (+ `DioApiClient`) — streams a GET response straight to disk: target path chosen by a `DownloadPathBuilder` once the headers are known, progress callback, `DownloadCancelToken` cancellation, partial file deleted on failure/cancel; same interceptors and `ErrorMapper` path as every other verb. Types `DownloadedFile`, `DownloadHeaders` (+ case-insensitive `firstValue`), `DownloadPathBuilder` — core/network/downloaded_file.dart.
- `DioApiClient.buildDio` — core/network/dio_api_client.dart (@visibleForTesting) — the single static stack builder (JSON defaults, `X-Client-Type: Flutter` header, interceptor chain, timeouts).
- `RefreshDioClient.create` — core/network/refresh/refresh_dio_client.dart — minimal isolated Dio client (no interceptors) for token refresh calls.
- `TokenRefreshService` — core/network/refresh/token_refresh_service.dart (+ impl) — executes refresh endpoint call, token rotation, and atomic secure storage update.
- `SessionCleaner` — core/network/session/session_cleaner.dart — core interface for wiping local session data without feature coupling.
- `CurrentEmployeeIdProvider` — core/services/current_employee_id_provider.dart — the signed-in employee id (`user.id`) as `ApiResult<int>`; implemented by the auth local data source over its cached profile, registered in `auth_injection.dart`.
- `SessionExpiredNotifier` — core/network/session/session_expired_notifier.dart — signals session expiration and tracks generation counters against logout races.
- Interceptors — core/network/interceptors/… — auth token (reads `AppConsts.accessTokenKey`, `requiresAuthExtra` opt-out — flag and header names in `ApiKeys`), token refresh (catches 401, single-flight refresh, retry, session expiry), logging (masks token values and Authorization headers before logging), error mapping.

## Errors
- `Failure` hierarchy — core/errors/failures.dart — list subtypes here (`InvalidCredentialsFailure` for a sign-in 401 vs. `UnauthorizedFailure` for other 401s vs. `SessionExpiredFailure` for terminal refresh rejection).
- `AppException` hierarchy — core/errors/exceptions.dart — typed errors including `SessionExpiredException` and `StaleSessionException`.
- Dio error classifier — core/errors/error_mapper.dart — maps exceptions to `Failure`.
- `ErrorBodyParser` — core/errors/error_body_parser.dart — the one place an error body becomes (serverMessage, fieldErrors, errorCode); the Dio classifier delegates here; tested in `test/core/errors/error_body_parser_test.dart`.
- `NetworkExceptionFactory` — core/errors/network_exception_factory.dart — builds `NetworkException`s (the only place the request-timeout 408 status is set) and resolves `NetworkErrorReason` from a wrapped cause chain; extracted from the Dio classifier, tested in `test/core/errors/network_exception_factory_test.dart`.

## Config
- `AppEnv` — core/config/app_env.dart — typed `.env` accessor (`BASE_URL`), loaded once in `main()` before DI; fail-fast when missing/empty; `debugSeed` is the test seam. `flutter_dotenv` is imported only here. `.env` is gitignored but bundled as an asset, so every build host must create it from `.env.example` first (a missing file fails the asset step); tests never need it.

## Utils
- `ApiResult<T>` (with `fold`) — core/utils/api_result.dart
- `PagedResult<T>` — core/utils/paged_result.dart — now carries optional `totalItems` (display-only)
- `Logger` — core/utils/logger.dart
- `DownloadCancelToken` + `DownloadProgressCallback` — core/utils/download_cancel_token.dart — client-agnostic cancel handle and progress signature for downloads.
- `PagedResultMapping.mapItems` — core/utils/paged_result_extensions.dart — converts a `PagedResult<Model>` into `PagedResult<Entity>` keeping the paging state.
- `Validators` — core/utils/validators.dart
- `Formatters` — core/utils/formatters.dart — `currency`/`money`/`compact` (compact for chart axes and count chips), chart-axis labels (`monthShort`, `monthYear`, `dayMonth`), `percent` for a 0..1 fraction, the single CRM date format (`crmDate`, e.g. `19 Oct 2026`) and locale-free relative timestamps (`relativeParts` → `RelativeTimeUnit`/`RelativeTimeParts`, so features choose the localized copy)
- `diffList<T>()` — core/utils/list_diff.dart — pure id-based list diff for animated list views (used by the notes thread, interactions feed and opportunities highlight ids)

## Helpers
- `WireDates` — core/helpers/wire_dates.dart — CRM date-only wire handling: parse/normalize to a UTC calendar day (`tryParseDateOnly`, `parseDateOnly`) and format (`yyyy-MM-dd`, pattern in `DateFormats`).
- `JsonReader` — core/helpers/json_reader.dart — defensive readers for decoded JSON (`requiredInt`/`optionalInt`/`requiredString`/`stringOrEmpty`/`requiredNum`/`optionalNum`/`requiredBool`/`requiredList`/`objectList`/dates/UTC instants, `wrapped` for `{key: {...}}` responses); a bad payload throws `FormatException`, which the error mapper turns into a `ParsingFailure`.
- `QueryParams` — core/helpers/query_params.dart — `compact` drops unset filters from a query map; `date` formats a date filter.
- `PagedEnvelope` — core/helpers/paged_envelope.dart — parses the `{count, next, previous, results}` page envelope into a `PagedResult` (`hasMore` from `next`).
- `DownloadFileNames` — core/helpers/download_file_names.dart — `Content-Disposition` parsing (quoted and RFC 5987 forms), safe file-name sanitizing, extension from content type, bare MIME type.

## Services
- `CrmDataChange` (+ `CrmDataKind`) — core/services/crm_data_change.dart — one successful CRM mutation (kind + customer id + optional opportunity id); never serialized.
- `CrmDataChangeService` (+ `StreamCrmDataChangeService` impl) — core/services/crm_data_change_service.dart / stream_crm_data_change_service.dart — in-memory broadcast of CRM mutations; repositories publish on success, screen holders subscribe and silently refetch; lazy singleton in `core_module.dart` (no replay, not persisted).
- `AppDirectories` (+ `AppDirectoriesImpl`) — core/services/app_directories.dart / app_directories_impl.dart — path of a file inside the app-private documents folder (folders created on demand, no storage permission); the only `path_provider` importer; lazy singleton in `core_module.dart`.
- `FileOpenerService` (+ `FileOpenerServiceImpl`, `FileOpenOutcome`) — core/services/file_opener_service.dart — opens a saved file with the app the system picks; the only `open_filex` importer; lazy singleton in `core_module.dart`.
- `FileShareService` (+ `FileShareServiceImpl`) — core/services/file_share_service.dart — offers a saved file to the system share sheet (also "save to Files"); the only `share_plus` importer; lazy singleton in `core_module.dart`.
- `EmployeeNameProvider` — core/services/employee_name_provider.dart — resolves employee ids to full names for payloads that carry only `employee_id`; implemented by `hr_employees` (`EmployeeNameProviderImpl`, registered in `hr_employees_injection.dart`): cached, de-duplicated, globally bounded concurrency, failures not cached, cache dropped when the session generation changes.

## HR list and details widgets
- List kit (`core/widgets/lists/`, exported by `widgets.dart`): `PagedListView<T>` (renders a `PagedListState`: shimmer skeleton, error, empty / "clear filters", items with staggered entrance, pull-to-refresh, load-more footer; a refresh failure keeps the list and shows an `InlineErrorBanner`), `PagedListFooter` (next-page skeleton that requests the page when built, or the error with retry under the kept items), `InlineErrorBanner`, `ListSearchField`, `SyncedSearchField` (follows the filter's search text), `ListFilterButton` (animated count badge), `ActiveFilterChips` + `ActiveFilter`, `FilterSheetScaffold`, `FilterChoiceGroup` + `FilterChoice`, `FilterDateField`, `FixedLinesText`, `ScrollableCenter`, `SkeletonText` (+ `lineHeight`), `SkeletonPill`.
- Screen frames and more list pieces (`core/widgets/lists/`): `ListScreenLayout` (app bar, search header, chips, list, centered max width), `DetailsScreenLayout`, `ListSearchFilterBar` (search + filter button), `FilterDateRangeFields` (from / to).
- Details kit (`core/widgets/details/`, exported by `widgets.dart`): `InitialsAvatar`, `SectionCard`, `InfoRow` (copy on long press — only once a masked value is revealed — and optional mask with reveal), `LinkRow` (tappable row pointing to a related record), plus `InfoRowSkeleton`, `SectionCardSkeleton` and `LinkRowSkeleton` with the same layout.
- `HrRouteLocations` — core/router/hr_route_locations.dart — builds HR navigation targets (employee details, skills filtered by category) and holds their parameter names; `HrRoutes` — core/router/hr_routes.dart — the HR route table spread into `AppRouterRoutes`.

## Paging (state for paginated lists, `core/paging/`)
- `PagedListState<T>` (`PagedListInitial`/`Loading`/`Success`/`Empty`/`Error`) — core/paging/paged_list_state.dart — one sealed state family for every paginated list; `Success` carries items, `hasMore`, `nextPage`, `totalItems`, `isLoadingMore`, `loadMoreFailure`.
- `PagedListCubit<T, F>` — core/paging/paged_list_cubit.dart — base Cubit for filtered lists without search (`load`, `applyFilter`, `refresh`, `loadMore`); a subclass only implements `fetchPage` through its use case; overtaken requests are dropped.
- `PagedListBloc<T, F>` + `PagedListEvent` — core/paging/paged_list_bloc.dart / paged_list_event.dart — base Bloc for lists with search-as-you-type (debounced search, restartable reloads, droppable load-more); a subclass implements `fetchPage` and `withSearch`; `refreshAndWait()` reloads and completes for a pull-to-refresh spinner.
- `debounceRestartable<E>` — core/paging/debounce_transformer.dart — debounce + switch event transformer.

## Local storage
- Secure storage abstraction — core/local/secure/secure_storage_client.dart (+ impl)
- Cache abstraction — core/local/cache/cache_service.dart (+ shared_preferences impl)

## Shared widgets
- `AppButton` (variants: filled/elevated/outlined/text, loading, icon, destructive) — core/widgets/app_button.dart
- `AppTextField` (label/hint/helper/prefix/suffix, validator, obscure toggle, `minLines`/`maxLines` for growing multiline fields) — core/widgets/app_text_field.dart
- `AppCard` (tappable, custom padding) — core/widgets/app_card.dart
- `StatusBadge` (success/warning/error/info/neutral, custom icon) — core/widgets/status_badge.dart
- `EmptyState` (title/message/icon, primary action button) — core/widgets/empty_state.dart
- `ErrorState` (title/message/icon, retry action button) — core/widgets/error_state.dart
- `AppDialog` (styled AlertDialog using theme tokens) — core/widgets/app_dialog.dart
- `ConfirmDialog` (confirmation dialog using AppDialog + showAppDialog) — core/widgets/confirm_dialog.dart
- `ProgressRing` (sweep ring driven by external progress) — core/widgets/progress_ring.dart
- `HighlightFlash` (one-shot accent flash overlay) — core/widgets/highlight_flash.dart
- Dashboard card parts — `DashboardCardHeader`, `DashboardLegendItem`, `AnimatedProgressRing` — core/widgets/dashboard/ (exported by `core/widgets/widgets.dart`) — title/subtitle header, coloured legend row and a ring that sweeps and counts up, shared by the CRM and HR dashboards.
- Charts — `AppBarChart`, `AppDonutChart`, `AppLineChart` (+ `ChartData`, `ChartScale`, shared painting) — core/widgets/charts/ (barrel `charts.dart`, also exported by `core/widgets/widgets.dart`) — `CustomPainter`-drawn charts, no chart package; scale maths separated for testing.
- Barrel: `core/widgets/widgets.dart`

## Animations (`core/animations/`, barrel `animations.dart`, cheat sheet `core/animations/README.md`, dev gallery `lib/dev/animations_showcase_page.dart`)
- Tokens — `AppDurations` (`fast`, `normal`, `slow`, `extraSlow`, `stagger`, loading loops), `AppCurves`, `AppAnimationConstants` — core/animations/tokens/… (the only place durations, curves, motion numbers live).
- Engine — `Entrance` — core/animations/entrance/entrance.dart — plays once on first build, Interval-based delay (no timers), honours `disableAnimations`.
- Entrances — `FadeIn`, `SlideIn`, `ScaleIn`, `FadeSlideIn`, `BlurIn` — core/animations/entrance/… (RTL-aware, generic over `child`).
- Progress-driven entrance layers (no controller; the caller supplies a progress window) — `AssemblyLayer`, `ClipReveal` — core/animations/entrance/… (used by the onboarding slide artwork assembly).
- Facade — `WidgetAnimations` (extension on `Widget`: `.fadeIn()`, `.slideIn()`, `.scaleIn()`, `.fadeSlideIn(delay:)`, `.blurIn()`, `.tapScale(onTap:)`, `.shake(controller)`, `.pulse()`, `.bounce(controller)`, `.staggered(index:)`, `.revealOnScroll()`) — core/animations/extensions/animate_extension.dart — thin pass-through to the widget of the same name; defaults stay on the widgets.
- Staggered — `StaggeredItem` (engine), `StaggeredListItem`, `StaggeredGridItem`, `StaggeredColumn` — core/animations/staggered/… — `index × stagger` delay, past-cap items render immediately; keep-alive so entrances never replay on scroll-back (bounded by `maxStaggerIndex`, not list length).
- Feedback — `TapScale`, `ShakeWidget`/`ShakeController`, `PulseWidget`, `BounceWidget`/`BounceController` — core/animations/feedback/… (press scale, error shake, breathing loop, one-shot pop; Shake/Bounce fire from a Cubit `trigger` counter or a controller, and every motion honours `disableAnimations`).
- Haptics — `AppHaptics` (+ `HapticType`) — core/animations/feedback/app_haptics.dart — the only caller of `HapticFeedback`; global `enabled` switch.
- Selection — `AnimatedChipSelector<T>` (+ `ChipItem` with optional count badge, `ChipItemWidget`) and `FloatingNavBar` (+ `FloatingNavItem`) — core/animations/selection/… — chip row with a sliding indicator (the chip paints no fill of its own so the indicator stays visible) and a floating bottom navigation bar driven by one continuous position (0..n-1) so the pill, icons and labels glide on taps and swipes.
- State transitions — `AppAnimatedSwitcher`, `AnimatedSizeWrapper`, `AnimatedCounter`, `ExpandableSection`, `AnimatedVisibility`, `DrawnCheck` (self-drawing checkmark + dot burst on first display; reduce-motion shows the final state) — core/animations/state/… — cross-fade between loading/content/error/empty (one key per state type), animated size, tabular-figure number counts, accordions and show/hide; hidden subtrees unmount unless `maintainState`, all honour `disableAnimations`.
- Idle / progress drivers — `IdleLoop` (breathing / float / travel loops that hold the settled frame when off), `PageIndicator` (morphing dots→pill, tappable), `ProgressDriver` (replay/toggle 0..1 timeline for slide entrances) — core/animations/state/… — all honour `disableAnimations`.
- Loading — `ShimmerScope` (one sweep controller + one ShaderMask per skeleton screen), `ShimmerBox` (rectangle/circle/text-line), `SkeletonListTile`/`SkeletonCard`/`SkeletonTextBlock`, `PulsingPlaceholder` (cheap opacity pulse for long lists), `AnimatedProgressBar` (determinate + indeterminate, RTL-aware) — core/animations/loading/… (theme-derived placeholder colors via `PlaceholderColors`; `disableAnimations` renders static placeholder colors; shimmer vs pulse guidance in the doc comments).
- Lottie — `AppLottie` (success/error/empty/loading named constructors + generic `.asset()`) — core/animations/lottie/… — the only `package:lottie` importer (features never import the package); composition-driven playback, `disableAnimations` freezes on the final frame (loading rests on the first) and still delivers `onCompleted` once, fallback icon/widget on a failed load, optional RTL mirroring; parent rebuilds never restart playback.
- Overlays — `showAppDialog` (focus-pull entrance with blurred barrier, in `app_dialog_route.dart`), `AppBottomSheet` (optional form mode: non-dismissible; optional `showDragHandle` so a dirty draft cannot be swiped away), `AppSnackbar` (+ `AppSnackbarType`/`AppSnackbarResult`), `AppPopupMenu`, `AppOverlayMotion` — core/animations/overlays/ — token-driven modal motion (blurred dialog barrier, drag-handled sheet, replace-don't-queue snackbar, anchor-positioned menu); every entry point reads `disableAnimations` through `AppOverlayMotion`. Barrel: `core/animations/overlays/overlays.dart`.
- Scroll-based — `RevealOnScroll` (one-shot viewport reveal, listener detaches after firing), `ParallaxWidget` (scroll-position-driven background, RTL-aware, no user controller needed), `CollapsingHeader` (SliverAppBar + FlexibleSpaceBar large title with a fading/zooming background slot), `AppBarFadeOnScroll` + `FadeOnScrollBar` (scroll-offset-driven bar background/elevation; controller or notification fed) — core/animations/scroll/… (geometry via the nearest viewport's render object; scroll-linked mappings are instantaneous, `disableAnimations` pins reveal/parallax/bar to their final state).
- Navigation — `AppPageTransitions` + `AppPageTransition` (fadeThrough, shared axis H/V, slide, scale, containerTransform, none), `AppRoute.create` (applies the app-wide default when a route names no transition), `AppHero`/`AppHeroTag` (card flights with the namespaced tag and the cross-fading shuttle), `AppContainerTransform.page` (card → details) — core/animations/navigation/… (`CustomTransitionPage` builders on token durations/curves, both routes animate, RTL- and `disableAnimations`-aware, iOS back-swipe via `_BackSwipeHost`).

## Extensions / helpers
- `BuildContext` extensions — core/extensions/context_extensions.dart (colors, textStyles, strings, responsive, navigation)
- `context.failureText(Failure)` — core/extensions/context_extensions.dart — the single Failure → localized screen copy (ERR-4; mirrors `ErrorMapper` wait phrasing); tested in `test/core/extensions/context_extensions_test.dart`

## Responsive
- `Responsive` facade — core/responsive/responsive.dart — width/height/radius/font/adapt scaling, binds engine via `ResponsiveScope`
- Scalers — `ResponsiveScaler`, `ScreenUtilScaler`, `IdentityResponsiveScaler` — core/responsive/…

## Theme / router / DI
- `AppTheme.light/dark` — core/theme/app_theme.dart (Material 3; registers `AppColorsExtension` + `AppTextStylesExtension`, full component themes, per-mode system overlay style; every font size, spacing and radius goes through `Responsive`, so `ResponsiveScope` must wrap `MaterialApp` — see main.dart)
- `context.colors` / `context.textStyles` — core/theme/extensions/…; raw palette `AppColors`, type scale `AppTextStyles`, `AppSpacing`, `AppRadius` — core/theme/…; font-family switch `Fonts.family` — core/constants/fonts.dart (placeholder, pubspec registers no font yet)
- go_router configuration — core/router/… (route table in `app_router_routes.dart` incl. the home/CRM/CRM-detail routes and the invalid-id page, route names in `route_names.dart`, paths in `route_paths.dart`, auth guard `RouteGuards.authRedirect` in `route_guards.dart`, in-memory pending flow in `pending_signup_session.dart`)
- Injection container — core/di/injection_container.dart (`initCoreModule` + one module file per feature: `splash_injection.dart`, `onboarding_injection.dart`, `auth_injection.dart`, `interactions_injection.dart`, `customer_notes_injection.dart`, `opportunities_injection.dart`, `dashboard_injection.dart`, and the eight HR modules `hr_employees_injection.dart`, `hr_skill_categories_injection.dart`, `hr_skills_injection.dart`, `hr_employee_skills_injection.dart`, `hr_attendance_injection.dart`, `hr_employment_contracts_injection.dart`, `hr_employee_documents_injection.dart`, `hr_employee_history_injection.dart`; the pattern is described in `feature_module_registry.md`)

## i18n
- slang generated strings — core/i18n/strings.g.dart, strings_en.g.dart (keys in assets/i18n/…; run `dart run slang` to regenerate)
