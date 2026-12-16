# HR Leave

> Last verified: 2026-12-16
> Path: `lib/features/hr_leave/`

## 1. Purpose
Leave types, balances, counted-days preview, leave requests and their actions.

## 2. Screens & routes
None yet (UI is a later phase).

## 3. File map
| Layer | Key files (relative to layer folder) | Responsibility |
|-------|--------------------------------------|----------------|
| domain | entities/leave_balance_entity.dart, entities/leave_preview_entity.dart, entities/leave_receipt_entity.dart, entities/leave_request_entity.dart, entities/leave_request_enums.dart, entities/leave_type_entity.dart, entities/leave_unit.dart, params/change_leave_status_params.dart, params/create_leave_request_params.dart, params/get_leave_requests_params.dart, params/leave_balances_params.dart, params/leave_preview_params.dart, params/leave_requests_filter.dart, repositories/leave_actions_repository.dart, repositories/leave_lookups_repository.dart, repositories/leave_requests_repository.dart, usecases/change_leave_status_usecase.dart, usecases/create_leave_request_usecase.dart, usecases/delete_leave_request_usecase.dart, usecases/get_leave_balances_usecase.dart, usecases/get_leave_request_usecase.dart, usecases/get_leave_requests_usecase.dart, usecases/get_leave_types_usecase.dart, usecases/preview_leave_usecase.dart | contracts, use cases |
| data | datasources/remote/leave_actions_remote_data_source.dart, datasources/remote/leave_lookups_remote_data_source.dart, datasources/remote/leave_requests_remote_data_source.dart, models/leave_balance_model.dart, models/leave_preview_model.dart, models/leave_receipt_model.dart, models/leave_request_model.dart, models/leave_request_wire.dart, models/leave_type_model.dart, models/leave_unit_wire.dart, repositories/leave_actions_repository_impl.dart, repositories/leave_lookups_repository_impl.dart, repositories/leave_requests_repository_impl.dart | HTTP and parsing |
| presentation | blocs/leave_request_list/leave_request_list_bloc.dart, cubits/leave_action/leave_action_cubit.dart, cubits/leave_action/leave_action_state.dart, cubits/leave_balances/leave_balances_cubit.dart, cubits/leave_balances/leave_balances_state.dart, cubits/leave_form/leave_form_cubit.dart, cubits/leave_form/leave_form_state.dart, cubits/leave_preview/leave_preview_cubit.dart, cubits/leave_preview/leave_preview_state.dart, cubits/leave_request_details/leave_request_details_cubit.dart, cubits/leave_request_details/leave_request_details_state.dart, cubits/leave_types/leave_types_cubit.dart, cubits/leave_types/leave_types_state.dart | state holders |

## 4. Entities & models
`LeaveBalanceEntity`, `LeavePreviewEntity`, `LeaveReceiptEntity`, `LeaveRequestEntity`, `LeaveTypeEntity`. Each has a matching `...Model` in `data/models/`.

## 5. Use cases
- `ChangeLeaveStatusUseCase`
- `CreateLeaveRequestUseCase`
- `DeleteLeaveRequestUseCase`
- `GetLeaveBalancesUseCase`
- `GetLeaveRequestUseCase`
- `GetLeaveRequestsUseCase`
- `GetLeaveTypesUseCase`
- `PreviewLeaveUseCase`

## 6. API & storage
| Endpoint | Method | Cache policy |
|----------|--------|--------------|
| `Endpoints.hrLeaveTypes` | GET | none |
| `Endpoints.hrLeaveBalances` | GET | none |
| `Endpoints.hrLeavePreview` | GET | none |
| `Endpoints.hrLeaveRequests` | GET/POST/PATCH/DELETE | none |

## 7. State
`LeaveRequestListBloc` (debounced search). Cubits: types, balances, preview, details, form (create) and action (submit/approve/refuse/cancel/delete). Holders: `LeaveRequestListBloc`, `LeaveActionCubit`, `LeaveBalancesCubit`, `LeaveFormCubit`, `LeavePreviewCubit`, `LeaveRequestDetailsCubit`, `LeaveTypesCubit`.

## 8. Dependencies
- Depends on (core): core/network, core/errors, core/constants, core/helpers, core/utils, core/di, core/paging
- Depends on (features): none
- Used by (features): none yet
- DI file: `core/di/hr_leave_injection.dart`

## 9. Localization
None yet (no UI).

## 10. Business rules & edge cases
draft → submitted → approved/refused; draft, submitted and approved can be cancelled; only drafts are deleted (id in the body). Approve/refuse belong to the assigned approver or a superuser and never to the requester; the server enforces it, the UI phase decides what to offer. The preview `holidays` list is not parsed: the collection shows no item shape.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
UI, view models and mappers are not built.

## 13. Changelog
- 2026-12-16 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection; no UI.
