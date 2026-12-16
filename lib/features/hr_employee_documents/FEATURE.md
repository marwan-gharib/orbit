# HR Employee Documents

> Last verified: 2026-12-15
> Path: `lib/features/hr_employee_documents/`

## 1. Purpose
Read-only employee document metadata (searchable list, single lookup) plus downloading a document's file to the device with progress and cancellation.

## 2. Screens & routes
- `/hr/documents` (query `employeeId`, `employeeName`) — `DocumentListScreen`: search as you type, filter sheet (type, expiry range), removable chips, paginated list; each row has a download button with a progress bar.
- `/hr/documents/:id` — `DocumentDetailsScreen`: header, download action, document data, validity, upload, link to the employee.
- A finished download opens `DownloadedFileSheet` (open / share the file); failures show a snackbar.

## 3. File map
| Layer | Key files (relative to feature root) | Responsibility |
|-------|--------------------------------------|----------------|
| presentation | blocs/document_list/document_list_bloc.dart, cubits/document_details/…, cubits/document_download/document_download_cubit.dart + document_download_state.dart | list, detail and download holders |
| domain | entities/document_entity.dart + document_type.dart + downloaded_document_entity.dart, repositories/documents_repository.dart, usecases/get_documents_usecase.dart + get_document_usecase.dart + download_document_usecase.dart, params/documents_filter.dart + get_documents_params.dart + download_document_params.dart | contract and use cases |
| data | datasources/remote/documents_remote_data_source.dart, models/document_model.dart + document_wire.dart + downloaded_document_model.dart, repositories/documents_repository_impl.dart | HTTP, parsing, file naming |
| presentation (UI) | screens/document_list_screen.dart + document_details_screen.dart; widgets/document_card(+_skeleton), document_details_view(+_skeleton), document_filter_sheet, document_download_button, document_download_progress, document_download_action, document_download_listener, downloaded_file_sheet; mappers/document_view_mapper, document_labels, document_active_filters; view_models/document_view_model | screens, download UI, skeletons |

## 4. Entities & models
| Entity | Key fields | Model (data) | Notes |
|--------|------------|--------------|-------|
| `DocumentEntity` | id, employeeId, employeeFirstName/LastName, type (`DocumentType`), name, expiryDate?, uploadedById?, uploadedByFirstName/LastName, uploadedAt | `DocumentModel` | `file_path` and `download_url` are never read: a download uses the document id |
| `DownloadedDocumentEntity` | documentId, filePath, fileName, mimeType? | `DownloadedDocumentModel` | the file lives in the app-private documents folder |

## 5. Use cases
| UseCase | Input | Output | Business rule (if any) |
|---------|-------|--------|------------------------|
| `GetDocumentsUseCase` | `GetDocumentsParams(filter, page, pageSize)` | `ApiResult<PagedResult<DocumentEntity>>` | none |
| `GetDocumentUseCase` | `int documentId` | `ApiResult<DocumentEntity>` | missing → `NotFoundFailure` |
| `DownloadDocumentUseCase` | `DownloadDocumentParams(documentId, documentName?, onProgress?, cancelToken?)` | `ApiResult<DownloadedDocumentEntity>` | a cancelled download fails with `CancelledFailure` |

## 6. API & storage
| Endpoint / key | Method | Used by (datasource method) | Cache policy |
|----------------|--------|-----------------------------|--------------|
| `Endpoints.hrDocuments` (trailing slash) | GET | `DocumentsRemoteDataSource.getDocuments` | none |
| `Endpoints.hrDocuments` + `?document_id=` | GET | `DocumentsRemoteDataSource.getDocument` (wrapped in `{document: ...}`) | none |
| `Endpoints.hrDocumentDownload` + `?document_id=` | GET (binary) | `DocumentsRemoteDataSource.downloadDocument` via `BaseApiClient.downloadToFile` | file kept on the device until the app data is cleared; downloading again replaces it |

## 7. State
- Bloc: `DocumentListBloc` — Bloc (reason: debounced search; extends `PagedListBloc`)
- Cubits: `DocumentDetailsCubit` (single load), `DocumentDownloadCubit` (one download at a time)
- States: core `PagedListState`; details `Loading/Success/Error`; download `DocumentDownloadInitial`, `DocumentDownloadLoading(documentId, received, total, progress?)`, `DocumentDownloadSuccess(file)`, `DocumentDownloadError(documentId, failure)`
- Transitions: `download(documentId, documentName?)` → `Loading` (progress emitted when the percentage moves) → `Success`/`Error`; `cancel()` → `Initial`; `reset()` → `Initial`
- Pagination: page number, `AppConsts.hrListPageSize`, `hasMore` from `next`

## 8. Dependencies
- Depends on (core): core/widgets (lists and details kits), core/animations, core/router (HrRouteLocations), core/i18n, core/services (FileOpenerService, FileShareService), core/network (BaseApiClient), core/errors (ErrorMapper), core/constants (Endpoints, ApiKeys, HrApiKeys, HrWireValues, AppConsts), core/helpers (JsonReader, QueryParams, PagedEnvelope), core/utils (ApiResult, PagedResult, PagedResultMapping), core/paging, core/di, core/services (AppDirectories), core/helpers (DownloadFileNames), core/utils (DownloadCancelToken)
- Depends on (features): none
- Used by (features): none yet
- DI file: `core/di/hr_employee_documents_injection.dart`

## 9. Localization
Strings live under `hr.documents.*` and `hr.common.*`.

## 10. Business rules & edge cases
- File name: `Content-Disposition` (quoted or RFC 5987 form), then the document's own name, then `document_<id>`; always sanitized (no path parts, no forbidden characters, length capped) and given an extension from the content type when missing.
- Each document is saved in its own sub-folder (`hr_documents/<id>/`), so equal names never collide; downloading the same document again overwrites its file.
- The download is streamed to disk; a failed or cancelled download leaves no partial file; the access token is attached and refreshed by the normal interceptors.
- Saving to the public Downloads folder, opening and sharing belong to the UI phase and work from `filePath`.
- Filters are exact match; an unset filter is not sent. Filter objects are immutable values: the UI phase builds a new one per change.
- Permissions are not applied yet: the backend returns all HR data to every user; role-based visibility is a later phase.

## 11. Tests
None. Skipped on purpose for this delivery (explicit request); add them before release.

## 12. Known issues / TODO
- Not verified on a device: the streaming download and its refresh-token retry (checked by reading the interceptor code).

## 13. Changelog
- 2026-12-01 — UI added: document list and details with search, filters, download progress, open and share.
- 2026-11-27 — Created: data, domain and Cubit/Bloc layers from the HR Postman collection (part 1); no UI.
- 2026-12-15 — Cards show a chevron so the details screen is discoverable; the type badge on details uses the type icon instead of a bare dot.
