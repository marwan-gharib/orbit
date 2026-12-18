<div align="center">

<img src="assets/images/orbit_logo_whiting_backround.png" alt="Orbit logo" width="160" />

# Orbit

**The all-in-one ERP for software companies, in your pocket.**

Projects, people, sales and finance in a single Flutter app built on a strict, testable Clean Architecture.

<p>
  <img alt="Flutter" src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white"/>
  <img alt="Dart" src="https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white"/>
  <img alt="Architecture" src="https://img.shields.io/badge/Clean_Architecture-feature--first-00C853?style=for-the-badge"/>
  <img alt="State" src="https://img.shields.io/badge/State-Cubit%2FBloc-7C4DFF?style=for-the-badge"/>
  <img alt="Status" src="https://img.shields.io/badge/Status-In_development-orange?style=for-the-badge"/>
</p>

</div>

---

## About

**Orbit** is an ERP platform designed around how software companies actually work: projects and delivery, the people who build them, the customers who buy them, and the money that flows through all of it.

This repository is the **Flutter mobile app**. It connects to the Orbit backend API and brings the day-to-day parts of the platform to your phone, so managers and teams can check the pipeline, review HR data and act on requests without opening a laptop.

## Modules

| Module | Status | What it covers |
| :--- | :--- | :--- |
| **CRM** | Done | Sales dashboard, opportunities, interactions, customer notes |
| **HR** | Done | Employees, attendance, leave, payroll, recruitment, appraisals, skills and more |
| **Project Management** | Planned | Projects, tasks, timesheets, sprints |
| **Finance** | Planned | Invoicing, expenses, budgets, reports |
| **Reporting & Analytics** | Planned | Executive dashboards and cross-module reports |

### CRM

- **Sales dashboard**: open pipeline, weighted forecast, won revenue, win ratio, pipeline by stage, closings by month and team ranking, all from one overview request.
- **Opportunities**: paginated list with debounced search, filters and stage chips; a detail page with a stage stepper, probability ring and tabs.
- **Interactions**: a feed grouped by date with type filters, plus add, edit and delete flows.
- **Customer notes**: a newest-first thread per customer, with a composer, edit sheet and delete dialog.
- **One tabbed shell**: all of the above live in a kept-alive CRM shell with a floating navigation bar, and changes in one tab silently refresh the others.

### HR

- **People**: employee directory, departments, job positions, employment contracts, career history and employee documents (with download).
- **Time and leave**: daily attendance, work schedules, public holidays, leave types, balances and leave requests with actions.
- **Talent**: recruitment openings and applicants (with CV download), performance appraisals, skill categories, skills and employee skill levels.
- **Payroll**: payroll records and a single payroll view.
- **HR dashboard**: KPIs, attendance, attention counters, hires and exits, workforce mix, department breakdown, payroll trend and hiring pipeline in one request.

> Most HR sections are browse-only views on mobile for now; leave requests support actions.

### Foundations

- Splash screen with session and onboarding checks
- Sign-in, sign-up (including Google Sign-In), pending-approval and employee-status flows
- Animated first-run onboarding that introduces the platform

## Roadmap

**Next for the mobile app**

- [ ] Project Management: projects, tasks, Kanban, timesheets, sprints and milestones
- [ ] Finance: invoicing, payments, expenses, budgets and financial reports
- [ ] Reporting & Analytics: executive KPI dashboards, charts with filters, export

**Future platform modules**

- [ ] Purchasing: suppliers, purchase requests and orders, approvals
- [ ] AI ChatBot: natural-language questions over system data, approvals from chat, Arabic and English
- [ ] IT Assets & DevOps: hardware and license inventory, environments, deployments, incidents

## Architecture

Orbit uses a **feature-first Clean Architecture**. Every feature owns its three layers and depends only inward:

```
Presentation  ──▶  Domain  ◀──  Data
 (screens, widgets,   (entities, use cases,   (API data sources, models,
  Cubits)              repository contracts)    repository implementations)
```

- The domain layer is pure Dart and never imports Flutter.
- Cubits depend on use cases only, never on repositories or data sources.
- Every network call returns an `ApiResult<T>` through a `BaseApiClient` abstraction, so errors are typed and never reach the UI as raw exceptions.
- A shared `lib/core/` layer provides the design system (theme, widgets, animations, responsive helpers), networking, paging, dependency injection, routing and constants, so features reuse it instead of re-implementing it.

### Tech stack

| Area | Technology |
| :--- | :--- |
| Framework | Flutter, Dart `^3.13` |
| State management | `flutter_bloc` (Cubit) with `bloc_concurrency` |
| Dependency injection | `get_it` |
| Navigation | `go_router` |
| Networking | `dio` behind `BaseApiClient` |
| Localization | `slang` (type-safe, generated) |
| Local storage | `flutter_secure_storage`, `shared_preferences` |
| Auth | `google_sign_in`, `firebase_core` |
| UI | `flutter_screenutil`, `lottie`, `flutter_svg` |
| Testing | `flutter_test`, `bloc_test`, `mocktail` |

### Project structure

```
lib/
├── core/          # theme, widgets, animations, responsive, network, paging, di, router, constants
├── features/      # one folder per feature, each with data / domain / presentation
│   ├── auth/  splash/  onboarding/
│   ├── crm_shell/  crm_dashboard/  opportunities/  interactions/  customer_notes/
│   └── hr_*/      # hr_hub, hr_employees, hr_attendance, hr_leave, hr_payrolls, ...
└── main.dart
docs/              # FEATURES_INDEX.md and CORE_MAP.md
```

## Getting started

**Prerequisites:** the Flutter SDK (Dart `^3.13.5`) and an Android or iOS device or emulator.

```bash
# 1. Clone
git clone https://github.com/marwan-gharib/orbit.git
cd orbit
git checkout development

# 2. Install dependencies
flutter pub get

# 3. Configure the environment
cp .env.example .env        # then fill in BASE_URL and GOOGLE_SERVER_CLIENT_ID

# 4. Generate the localization code
dart run slang

# 5. Run
flutter run
```

| Variable | Description |
| :--- | :--- |
| `BASE_URL` | Root URL of the Orbit backend API |
| `GOOGLE_SERVER_CLIENT_ID` | OAuth server client ID used for Google Sign-In |

> `.env` is bundled into the app, so it must only hold non-secret configuration.

```bash
flutter test      # run the test suite
flutter analyze   # static analysis
```

## Engineering conventions

The codebase follows a documented rule set, kept in `AGENTS.md` and `.opencode/rules/`:

- Core first: reuse `lib/core/` before writing anything new.
- No hardcoded user-facing strings, colors, keys, endpoints or routes; they live in constants and generated localization.
- Responsive sizing and motion go through the core helpers, never raw values.
- No file over 300 lines.
- Every feature has a `FEATURE.md`, indexed in [`docs/FEATURES_INDEX.md`](docs/FEATURES_INDEX.md).

## Author

**Marwan Gharib**, Flutter developer · [GitHub](https://github.com/marwan-gharib) · [LinkedIn](https://www.linkedin.com/in/marwan-gharib)
