# LockSys API Contracts

Governing standard: ISO/IEC/IEEE 12207:2017 Software life cycle processes; ISO/IEC/IEEE 15289:2019 Documentation processes and products.
Owner role: Backend Engineer ([backend-engineer role](../../../01-roles/backend-engineer.md)).
Reviewers: Frontend Engineer, Mobile Engineer, Embedded and IoT Engineer, Security Engineer, QA Engineer.
Status vocabulary: Implemented, Verified, Tested, Approved, Proposed, Assumption, Unknown, Contradictory.

> Provenance: You find source paths, freeze dates, and file lists in the [source freeze manifest](../10-maintenance/source-freeze-manifest.md). Table tags name hub lineage 2025-06-15 and rental lineage 2024-06-29.

## 1. Purpose and scope

You build kiosk clients against the Kiosk App Service surface. Operator and admin clients call the Relacsys Service surface. Portal customers call PortalController actions in the Relacsys Service surface.

Table 1 lists 412 actions: 204 hub lineage actions from 32 active hub controller files, and 208 rental lineage actions from 33 active rental controller files. Table 2 lists 12 planned platform endpoints under `/api/v1/`. Hub projects target net8.0. Rental projects target net6.0.

MQTT traffic from hardware integrators has no HTTP route in Table 1. You mark the MQTT surface Unknown here and read the SAD statement in [SAD](../03-architecture/sad.md) Section 6.2.

## 2. Conventions and contract rules

- Authentication, implemented surface: You send the header named in the Auth rule column. The `APIAuthenKey` filter reads the header named after the enum member on the action or class: `terminal_id`, `api_token`, or `user_token` in hub code, and `HeaderKeyEnum` names in rental code. Hub sample code returns status 401 with an Unauthorized message for a missing or invalid value.
- Authorization, implemented surface: Relacsys actions add `APIPermission(PermissionControllerEnum..., PermissionFunctionEnum...)` rules. You send a valid `user_token` and hold the named permission for the action. Table 1 gives the attribute text per action. Actions with no auth attribute carry Unknown in the Auth rule column.
- Authentication, planned platform: ADR-010 gives JWT tokens with MFA (TOTP). ADR-002 gives the tenant identifier from the JWT claim. Status: Proposed. You read the decisions in the [ADR index](../03-architecture/adr-index.md).
- Authorization, planned platform: ADR-011 gives RBAC with predefined roles and custom roles. Status: Proposed.
- Versioning: Table 2 paths carry `/api/v1/`. Table 1 routes carry no version segment. You mark Table 1 versioning Unknown.
- Request shape: You send route values for `{id}` and `{transaction_id}` segments. Hub sample actions take `[FromBody]` JSON bodies on write actions, `[FromQuery]` `PaginationFilter` values plus filter objects on list actions, and `[FromForm]` form data on the snapshot upload in TransactionController. Rental sample PortalController `CustomerLogin` takes a `phoneNumber` parameter. Per-action field lists beyond these patterns stay Unknown in this document.
- Response shape: Hub kiosk sample actions return `ApiJsonResult` with `message`, `data`, `code`, and `error` fields. Hub Relacsys sample actions return `Ok(result)` from service calls. Kiosk AuthController sample code returns `BadRequest` with the exception text on failure. You read the per-action response field list as Unknown apart from these patterns.
- Errors, implemented surface: Hub `ApiJsonResult` gives code 400 for `ValidationError`, code 422 for `Error`, and code 500 for `ExceptionError`. The auth filter returns status 401 for missing or invalid credentials. Rental error body shape stays Unknown here.
- Errors, planned platform: BMAD Section 5 gives a JSON:API style error body with `errors`, `id`, `status`, `title`, `detail`, and `source.pointer` fields. Status: Proposed.
- Pagination: ADR-001 promises standard pagination under the JSON:API envelope for the planned platform. Hub Relacsys list sample actions take `PaginationFilter` query values. Rental pagination rules stay Unknown.
- Idempotency: You state no idempotency key rule. Status: Unknown on all surfaces.
- Rate limits and timeouts: ADR-001 and the BMAD gateway diagram name rate limiting at the gateway for the planned platform. Sources give no numeric limit and no timeout value. You mark both Unknown.

## 3. Table 1: Implemented routes (active controller actions)

Table 1 lists 412 actions: 204 hub lineage actions and 208 rental lineage actions. The Surface column names the service surface. The Source column gives the lineage tag. Route text comes from the class route plus the action route and HTTP method attribute. Status per row: Implemented for route, method, and auth attribute presence.

| Surface | Controller | Action | Route | Method | Auth rule | Source |
|---|---|---|---|---|---|---|
| Gateway | WeatherForecastController | Get | `[controller]` | GET | Unknown (no auth attribute on class or action) | hub lineage 2025-06-15 |
| Kiosk App Service | AuthController | TerminalLogin | `/api/auth/terminal-login` | POST | APIAuthenKey(HeaderAuthEnum.terminal_id) | hub lineage 2025-06-15 |
| Kiosk App Service | AuthController | AdminLogin | `/api/auth/admin-login` | POST | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | AuthController | StaffLogin | `/api/auth/staff-login` | POST | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | AuthController | TerminalHwcData | `/api/auth/terminal-hwc` | GET | APIAuthenKey(HeaderAuthEnum.terminal_id) | hub lineage 2025-06-15 |
| Kiosk App Service | AuthController | ServiceOpenLocker | `/api/auth/service-open-locker` | POST | Unknown (no auth attribute on class or action) | hub lineage 2025-06-15 |
| Kiosk App Service | AuthController | ServiceOpenLocker | `/api/auth/service-ab-log` | POST | APIAuthenKey(HeaderAuthEnum.terminal_id) | hub lineage 2025-06-15 |
| Kiosk App Service | CacheController | UpdateCacheData | `/api/cache` | POST | Unknown (no auth attribute on class or action) | hub lineage 2025-06-15 |
| Kiosk App Service | ConsumerController | UploadFaceImage | `/api/consumer/face-image` | POST | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | ConsumerController | UpdateFaceInfo | `/api/consumer/face-info` | POST | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | ConsumerController | GetFaceInfo | `/api/consumer/faces-info` | GET | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | SubTransactionController | UpdateSubTransaction | `/api/sub-transaction` | POST | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | SubTransactionController | GetSubTransactions | `/api/sub-transaction` | GET | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | TerminalController | GetSetting | `/api/terminal/settings` | GET | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | TerminalController | DisableLocker | `/api/terminal/disable-locker` | PUT | APIAuthenKey(HeaderAuthEnum.api_token); APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Kiosk App Service | TerminalController | Ablog | `/api/terminal/ab-log` | POST | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | TerminalController | GetPackages | `/api/terminal/packages` | POST | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | TerminalController | GetLockerSizes | `/api/terminal/locker-sizes` | POST | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | TerminalController | GetAllPaymentMethods | `/api/terminal/payment-methods` | POST | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | TerminalController | GetAllTermAndConditions | `/api/terminal/term-and-conditions` | POST | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | TerminalController | GetDataSync | `/api/terminal/get-sync` | POST | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | TerminalController | CheckSensorData | `/api/terminal/check-sensor-data` | POST | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | TerminalController | DeviceInformation | `/api/terminal/device-information` | POST | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | TerminalController | UpdateCommandLog | `/api/terminal/command-log` | PUT | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | TransactionController | GetTransaction | `/api/transaction` | GET | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | TransactionController | CreateTransaction | `/api/transaction` | POST | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | TransactionController | UpsertSubTransaction | `/api/transaction/{id}/sub-transactions` | GET | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | TransactionController | UploadTransactionImage | `/api/transaction/{id}/snapshot` | POST | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | TransactionController | UpdateTransactionLog | `/api/transaction/transaction-log` | POST | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | TransactionController | GetTransactionLog | `/api/transaction/{transaction_id}/transaction-log` | GET | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | TransactionController | UpdatePaymentLog | `/api/transaction/payment-log` | POST | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | TransactionController | GetPaymentLog | `/api/transaction/{transaction_id}/payment-log` | GET | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Kiosk App Service | TransactionController | AddInvoiceInformation | `/api/transaction/{transaction_id}/invoice-information` | POST | APIAuthenKey(HeaderAuthEnum.api_token) | hub lineage 2025-06-15 |
| Relacsys Service | AuthController | Login | `/api/auth/login` | POST | Unknown (no auth attribute on class or action) | hub lineage 2025-06-15 |
| Relacsys Service | AuthController | RefreshToken | `/api/auth/refresh-token` | PUT | Unknown (no auth attribute on class or action) | hub lineage 2025-06-15 |
| Relacsys Service | AuthController | Logout | `/api/auth/logout` | PUT | APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Relacsys Service | AuthController | RefreshToken | `/api/auth/token-reset-pass` | POST | Unknown (no auth attribute on class or action) | hub lineage 2025-06-15 |
| Relacsys Service | AuthController | SetPass | `/api/auth/set-pass` | PUT | Unknown (no auth attribute on class or action) | hub lineage 2025-06-15 |
| Relacsys Service | AuthController | ForgotPassword | `/api/auth/forgot-pass` | PUT | Unknown (no auth attribute on class or action) | hub lineage 2025-06-15 |
| Relacsys Service | AuthController | GetPasswordPolicy | `/api/auth/password-policy` | GET | Unknown (no auth attribute on class or action) | hub lineage 2025-06-15 |
| Relacsys Service | AuthController | StartSystem | `/api/auth/start-system` | PUT | Unknown (no auth attribute on class or action) | hub lineage 2025-06-15 |
| Relacsys Service | AuthController | DecryptData | `/api/auth/test-decrypt-data` | PUT | Unknown (no auth attribute on class or action) | hub lineage 2025-06-15 |
| Relacsys Service | AuthController | EncryptData | `/api/auth/test-encrypt-data` | PUT | Unknown (no auth attribute on class or action) | hub lineage 2025-06-15 |
| Relacsys Service | BasicController | GetTerminals | `/api/basic/terminals` | GET | APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Relacsys Service | BasicController | GetDedicatedTerminals | `/api/basic/terminals-dedicated` | GET | APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Relacsys Service | BasicController | GetBlocks | `/api/basic/blocks` | GET | APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Relacsys Service | BasicController | GetLockerSizes | `/api/basic/locker-sizes` | GET | APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Relacsys Service | BasicController | GetUsers | `/api/basic/users` | GET | APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Relacsys Service | BasicController | GetGroupUsers | `/api/basic/group-users` | GET | APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Relacsys Service | BasicController | GetExternalUsers | `/api/basic/external-users` | GET | APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Relacsys Service | BasicController | GetSendMethods | `/api/basic/send-method` | GET | APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Relacsys Service | BasicController | GetPackageBases | `/api/basic/package-bases` | GET | APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Relacsys Service | BasicController | GetPaymentMethods | `/api/basic/payment-methods` | GET | APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Relacsys Service | BasicController | GetKioskLanguages | `/api/basic/kiosk-languages` | GET | APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Relacsys Service | BasicController | GetCurrencies | `/api/basic/currencies` | GET | APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Relacsys Service | BasicController | GetTermAndConditions | `/api/basic/term-and-conditions` | GET | APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Relacsys Service | CurrencyController | CreateCurrency | `/api/currency` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.CURRENCY, PermissionFunctionEnum.CREATE) | hub lineage 2025-06-15 |
| Relacsys Service | CurrencyController | UpdateCurrency | `/api/currency/{id}` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.CURRENCY, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | CurrencyController | GetCurrencies | `/api/currency` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.CURRENCY, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | CurrencyController | GetCurrency | `/api/currency/{id}` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.CURRENCY, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | CurrencyController | DeleteCurrency | `/api/currency/{id}` | DELETE | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.CURRENCY, PermissionFunctionEnum.DELETE) | hub lineage 2025-06-15 |
| Relacsys Service | CustomerInvoiceController | GetInvoiceInformationReserved | `/api/customer_invoice/{transaction_id}` | GET | Unknown (no auth attribute on class or action) | hub lineage 2025-06-15 |
| Relacsys Service | CustomerInvoiceController | CustomerUpdateInfo | `/api/customer_invoice/{transaction_id}` | PUT | Unknown (no auth attribute on class or action) | hub lineage 2025-06-15 |
| Relacsys Service | DashboardController | GetTransactions | `/api/dashboard/recents` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.DASHBOARD, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | DashboardController | GetTransactionParcel | `/api/dashboard/transactions/parcel` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.DASHBOARD, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | DashboardController | GetLockerParcel | `/api/dashboard/locker/active` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.DASHBOARD, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | DashboardController | GetLockerSizeUtilizationReport | `/api/dashboard/locker-sizes/report` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.DASHBOARD, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | DashboardController | GetLockerSizeRevenueReport | `/api/dashboard/revenue/locker-sizes` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.DASHBOARD, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | DashboardController | GetRevenueReportByDate | `/api/dashboard/revenue/today` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.DASHBOARD, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | DashboardController | GetRevenueReportByDateRange | `/api/dashboard/revenue/range` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.DASHBOARD, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | DashboardController | GetTerminalRevenueReport | `/api/dashboard/revenue/terminals` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.DASHBOARD, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | DashboardController | GetRatingTransactions | `/api/dashboard/rating` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.DASHBOARD, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | DashboardController | GetPackageRevenueReport | `/api/dashboard/revenue/packages` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.DASHBOARD, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | ExternalUserController | CreateUser | `/api/external-user` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.EXTERNAL_USER, PermissionFunctionEnum.CREATE) | hub lineage 2025-06-15 |
| Relacsys Service | ExternalUserController | ImportExternalUser | `/api/external-user/import` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.EXTERNAL_USER, PermissionFunctionEnum.CREATE) | hub lineage 2025-06-15 |
| Relacsys Service | ExternalUserController | UpdateUser | `/api/external-user/{id}` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.EXTERNAL_USER, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | ExternalUserController | PromoteUser | `/api/external-user/promote/{id}` | PATCH | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.EXTERNAL_USER, PermissionFunctionEnum.PROMOTE) | hub lineage 2025-06-15 |
| Relacsys Service | ExternalUserController | GetsUser | `/api/external-user` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.EXTERNAL_USER, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | ExternalUserController | GetUser | `/api/external-user/{id}` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.EXTERNAL_USER, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | ExternalUserController | DeleteUser | `/api/external-user/{id}` | DELETE | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.EXTERNAL_USER, PermissionFunctionEnum.DELETE) | hub lineage 2025-06-15 |
| Relacsys Service | ExternalUserController | DeleteAllUser | `/api/external-user` | DELETE | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.EXTERNAL_USER, PermissionFunctionEnum.DELETE) | hub lineage 2025-06-15 |
| Relacsys Service | ExternalUserController | UpdateStatus | `/api/external-user/status/{id}` | PATCH | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.EXTERNAL_USER, PermissionFunctionEnum.BLOCK) | hub lineage 2025-06-15 |
| Relacsys Service | ExternalUserController | MassActions | `/api/external-user/status` | PATCH | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.EXTERNAL_USER, PermissionFunctionEnum.MASS) | hub lineage 2025-06-15 |
| Relacsys Service | GroupUserController | CreateGroupUser | `/api/group-user` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.GROUP, PermissionFunctionEnum.CREATE) | hub lineage 2025-06-15 |
| Relacsys Service | GroupUserController | UpdateUser | `/api/group-user/{id}` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.GROUP, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | GroupUserController | GetsUser | `/api/group-user` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.GROUP, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | GroupUserController | GetUser | `/api/group-user/{id}` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.GROUP, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | GroupUserController | DeleteUser | `/api/group-user/{id}` | DELETE | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.GROUP, PermissionFunctionEnum.DELETE) | hub lineage 2025-06-15 |
| Relacsys Service | InvoiceInformationController | GetInvoiceInformations | `/api/invoice-information` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.VIEW_OPERATION_LOG, PermissionFunctionEnum.INVOICE) | hub lineage 2025-06-15 |
| Relacsys Service | KioskLanguageController | CreateKioskLanguage | `/api/kiosk-language` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.KIOSK_LANGUAGE, PermissionFunctionEnum.CREATE) | hub lineage 2025-06-15 |
| Relacsys Service | KioskLanguageController | UpdateKioskLanguage | `/api/kiosk-language/{id}` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.KIOSK_LANGUAGE, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | KioskLanguageController | UpdateKioskLanguage | `/api/kiosk-language/{id}/status` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.KIOSK_LANGUAGE, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | KioskLanguageController | GetKioskLanguages | `/api/kiosk-language` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.KIOSK_LANGUAGE, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | KioskLanguageController | GetKioskLanguage | `/api/kiosk-language/{id}` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.KIOSK_LANGUAGE, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | KioskLanguageController | DeleteKioskLanguage | `/api/kiosk-language/{id}` | DELETE | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.KIOSK_LANGUAGE, PermissionFunctionEnum.DELETE) | hub lineage 2025-06-15 |
| Relacsys Service | LayoutTemplateController | CreateLockerTemplate | `/api/layout-template` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.LAYOUT_TOOL, PermissionFunctionEnum.CREATE) | hub lineage 2025-06-15 |
| Relacsys Service | LayoutTemplateController | UpdateLockerTemplate | `/api/layout-template/{id}` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.LAYOUT_TOOL, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | LayoutTemplateController | UpdateLockerTemplateData | `/api/layout-template/{id}/details` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.LAYOUT_TOOL, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | LayoutTemplateController | GetPreviewLayoutTemplates | `/api/layout-template/previews` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER, PermissionFunctionEnum.IMPORT) | hub lineage 2025-06-15 |
| Relacsys Service | LayoutTemplateController | GetPreviewLayoutTemplate | `/api/layout-template/preview/{id}` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER, PermissionFunctionEnum.IMPORT) | hub lineage 2025-06-15 |
| Relacsys Service | LayoutTemplateController | GetLayoutTemplate | `/api/layout-template` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.LAYOUT_TOOL, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | LayoutTemplateController | GetLockerTemplate | `/api/layout-template/{id}` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.LAYOUT_TOOL, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | LayoutTemplateController | DeleteLockerTemplate | `/api/layout-template/{id}` | DELETE | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.LAYOUT_TOOL, PermissionFunctionEnum.DELETE) | hub lineage 2025-06-15 |
| Relacsys Service | LockerController | ImportLocker | `/api/locker/import` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER, PermissionFunctionEnum.IMPORT) | hub lineage 2025-06-15 |
| Relacsys Service | LockerController | CreateLocker | `/api/locker` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER, PermissionFunctionEnum.CREATE) | hub lineage 2025-06-15 |
| Relacsys Service | LockerController | UpdateLocker | `/api/locker/{id}` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | LockerController | GetLockers | `/api/locker` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | LockerController | GetLocker | `/api/locker/{id}` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | LockerController | DeleteLocker | `/api/locker/{id}` | DELETE | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER, PermissionFunctionEnum.DELETE) | hub lineage 2025-06-15 |
| Relacsys Service | LockerController | UpdateLockerStatus | `/api/locker/status/{id}` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | LockerController | GetLockerDiagram | `/api/locker/diagram` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.DASHBOARD, PermissionFunctionEnum.VIEW_LOCATION) | hub lineage 2025-06-15 |
| Relacsys Service | LockerSizeController | CreateLockerSize | `/api/locker-size` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER_SIZE, PermissionFunctionEnum.CREATE) | hub lineage 2025-06-15 |
| Relacsys Service | LockerSizeController | UpdateLockerSize | `/api/locker-size/{id}` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER_SIZE, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | LockerSizeController | GetLockerSizes | `/api/locker-size` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER_SIZE, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | LockerSizeController | GetLockerSize | `/api/locker-size/{id}` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER_SIZE, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | LockerSizeController | DeleteLockerSize | `/api/locker-size/{id}` | DELETE | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER_SIZE, PermissionFunctionEnum.DELETE) | hub lineage 2025-06-15 |
| Relacsys Service | LogRetriveController | GetAbnormalityLogs | `/api/logs/abnormality` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.VIEW_OPERATION_LOG, PermissionFunctionEnum.ABNORMALITY) | hub lineage 2025-06-15 |
| Relacsys Service | LogRetriveController | GetActivityLogs | `/api/logs/activity` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.VIEW_SYSTEM_LOG, PermissionFunctionEnum.ACTIVITY) | hub lineage 2025-06-15 |
| Relacsys Service | LogRetriveController | GetLoginLogs | `/api/logs/login` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.VIEW_SYSTEM_LOG, PermissionFunctionEnum.LOGIN) | hub lineage 2025-06-15 |
| Relacsys Service | LogRetriveController | GetLockerLogs | `/api/logs/locker` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.VIEW_OPERATION_LOG, PermissionFunctionEnum.LOCKER) | hub lineage 2025-06-15 |
| Relacsys Service | LogRetriveController | GetNotificationLogs | `/api/logs/notification` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.VIEW_OPERATION_LOG, PermissionFunctionEnum.NOTIFICATION) | hub lineage 2025-06-15 |
| Relacsys Service | LogRetriveController | GetPaymentLogs | `/api/logs/payment` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.VIEW_OPERATION_LOG, PermissionFunctionEnum.PAYMENT) | hub lineage 2025-06-15 |
| Relacsys Service | LogRetriveController | GetRatingLogs | `/api/logs/rating` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.VIEW_OPERATION_LOG, PermissionFunctionEnum.RATING) | hub lineage 2025-06-15 |
| Relacsys Service | MediaController | GetWorkFlowSetting | `/api/media/up-file` | POST | APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Relacsys Service | NotificationTemplateController | Create | `/api/notification-template` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.NOTIFICATION_TEMPLATE, PermissionFunctionEnum.CREATE) | hub lineage 2025-06-15 |
| Relacsys Service | NotificationTemplateController | Get | `/api/notification-template/{id}` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.NOTIFICATION_TEMPLATE, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | NotificationTemplateController | GetAll | `/api/notification-template` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.NOTIFICATION_TEMPLATE, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | NotificationTemplateController | Update | `/api/notification-template/{id}` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.NOTIFICATION_TEMPLATE, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | NotificationTemplateController | Delete | `/api/notification-template/{id}` | DELETE | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.NOTIFICATION_TEMPLATE, PermissionFunctionEnum.DELETE) | hub lineage 2025-06-15 |
| Relacsys Service | NotificationTemplateController | SendTest | `/api/notification-template/{id}/send` | POST | APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Relacsys Service | PackageBaseController | CreatePackageBase | `/api/package-base` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.PACKAGE_BASE, PermissionFunctionEnum.CREATE) | hub lineage 2025-06-15 |
| Relacsys Service | PackageBaseController | UpdatePackageBase | `/api/package-base/{id}` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.PACKAGE_BASE, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | PackageBaseController | UpdatePackageBase | `/api/package-base/{id}/status` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.PACKAGE_BASE, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | PackageBaseController | GetPackageBases | `/api/package-base` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.PACKAGE_BASE, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | PackageBaseController | GetPackageBase | `/api/package-base/{id}` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.PACKAGE_BASE, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | PackageBaseController | DeletePackageBase | `/api/package-base/{id}` | DELETE | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.PACKAGE_BASE, PermissionFunctionEnum.DELETE) | hub lineage 2025-06-15 |
| Relacsys Service | PackageController | CreatePackage | `/api/package` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.PACKAGE, PermissionFunctionEnum.CREATE) | hub lineage 2025-06-15 |
| Relacsys Service | PackageController | UpdatePackage | `/api/package/{id}` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.PACKAGE, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | PackageController | UpdatePackage | `/api/package/{id}/status` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.PACKAGE, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | PackageController | GetPackages | `/api/package` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.PACKAGE, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | PackageController | GetPackage | `/api/package/{id}` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.PACKAGE, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | PackageController | DeletePackage | `/api/package/{id}` | DELETE | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.PACKAGE, PermissionFunctionEnum.DELETE) | hub lineage 2025-06-15 |
| Relacsys Service | PaymentMethodController | CreatePaymentMethod | `/api/payment-method` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.PAYMENT_METHOD, PermissionFunctionEnum.CREATE) | hub lineage 2025-06-15 |
| Relacsys Service | PaymentMethodController | UpdatePaymentMethod | `/api/payment-method/{id}` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.PAYMENT_METHOD, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | PaymentMethodController | UpdatePaymentMethod | `/api/payment-method/{id}/status` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.PAYMENT_METHOD, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | PaymentMethodController | GetPaymentMethods | `/api/payment-method` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.PAYMENT_METHOD, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | PaymentMethodController | GetPaymentMethod | `/api/payment-method/{id}` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.PAYMENT_METHOD, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | PaymentMethodController | DeletePaymentMethod | `/api/payment-method/{id}` | DELETE | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.PAYMENT_METHOD, PermissionFunctionEnum.DELETE) | hub lineage 2025-06-15 |
| Relacsys Service | SelfController | GetPermissionAccept | `/api/self/permission-accept` | GET | APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Relacsys Service | SelfController | SelfInfo | `/api/self` | GET | APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Relacsys Service | SelfController | UpdateUser | `/api/self` | PUT | APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Relacsys Service | SelfController | UpdatePass | `/api/self/update-pass` | PUT | APIAuthenKey(HeaderAuthEnum.user_token) | hub lineage 2025-06-15 |
| Relacsys Service | SendMethodController | CreateSendMethod | `/api/send-method` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.NOTIFICATION_DRIVER, PermissionFunctionEnum.CREATE) | hub lineage 2025-06-15 |
| Relacsys Service | SendMethodController | UpdateSendMethod | `/api/send-method/{id}` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.NOTIFICATION_DRIVER, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | SendMethodController | GetsSendMethods | `/api/send-method` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.NOTIFICATION_DRIVER, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | SendMethodController | GetSendMethod | `/api/send-method/{id}` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.NOTIFICATION_DRIVER, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | SendMethodController | DeleteSendMethod | `/api/send-method/{id}` | DELETE | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.NOTIFICATION_DRIVER, PermissionFunctionEnum.DELETE) | hub lineage 2025-06-15 |
| Relacsys Service | SettingController | GetWorkFlowSetting | `/api/setting/workflow` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.SETTING, PermissionFunctionEnum.WORKFLOW) | hub lineage 2025-06-15 |
| Relacsys Service | SettingController | GetSystemSetting | `/api/setting/system` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.SETTING, PermissionFunctionEnum.SYSTEM) | hub lineage 2025-06-15 |
| Relacsys Service | SettingController | GetKioskAppConfig | `/api/setting/kiosk-app` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.SETTING, PermissionFunctionEnum.KIOSK) | hub lineage 2025-06-15 |
| Relacsys Service | SettingController | GetPasswordPolicySetting | `/api/setting/password-policy` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.SETTING, PermissionFunctionEnum.PASSWORD_POLICY) | hub lineage 2025-06-15 |
| Relacsys Service | SettingController | UpdateWorkflowSetting | `/api/setting/workflow` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.SETTING, PermissionFunctionEnum.WORKFLOW) | hub lineage 2025-06-15 |
| Relacsys Service | SettingController | UpdateSystemSetting | `/api/setting/system` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.SETTING, PermissionFunctionEnum.SYSTEM) | hub lineage 2025-06-15 |
| Relacsys Service | SettingController | UpdateKioskAppSetting | `/api/setting/kiosk-app` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.SETTING, PermissionFunctionEnum.KIOSK) | hub lineage 2025-06-15 |
| Relacsys Service | SettingController | UpdatePasswordPolicySetting | `/api/setting/password-policy` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.SETTING, PermissionFunctionEnum.PASSWORD_POLICY) | hub lineage 2025-06-15 |
| Relacsys Service | SettingController | ExecutePasswordPolicy | `/api/setting/execute-password-policy` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.SETTING, PermissionFunctionEnum.PASSWORD_POLICY) | hub lineage 2025-06-15 |
| Relacsys Service | TermAndConditionController | CreateTermAndCondition | `/api/term-and-condition` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.CONTENT_EDITOR, PermissionFunctionEnum.CREATE) | hub lineage 2025-06-15 |
| Relacsys Service | TermAndConditionController | UpdateTermAndCondition | `/api/term-and-condition/{id}` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.CONTENT_EDITOR, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | TermAndConditionController | UpdateTermAndConditionStatus | `/api/term-and-condition/{id}/status` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.CONTENT_EDITOR, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | TermAndConditionController | GetTermAndConditions | `/api/term-and-condition` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.CONTENT_EDITOR, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | TermAndConditionController | GetTermAndCondition | `/api/term-and-condition/{id}` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.CONTENT_EDITOR, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | TermAndConditionController | DeleteTermAndCondition | `/api/term-and-condition/{id}` | DELETE | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.CONTENT_EDITOR, PermissionFunctionEnum.DELETE) | hub lineage 2025-06-15 |
| Relacsys Service | TerminalController | CreateTerminal | `/api/terminal` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TERMINAL, PermissionFunctionEnum.CREATE) | hub lineage 2025-06-15 |
| Relacsys Service | TerminalController | UpdateTerminal | `/api/terminal/{id}` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TERMINAL, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | TerminalController | UpdateSettingsTerminal | `/api/terminal/settings/{id}` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TERMINAL, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | TerminalController | GetSettingsTerminal | `/api/terminal/settings/{id}` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TERMINAL, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | TerminalController | GetTerminals | `/api/terminal` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TERMINAL, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | TerminalController | GetTerminalCommandLogs | `/api/terminal/command-logs` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TERMINAL, PermissionFunctionEnum.VIEW_COMMAND_LOG) | hub lineage 2025-06-15 |
| Relacsys Service | TerminalController | GetTerminal | `/api/terminal/{id}` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TERMINAL, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | TerminalController | DeleteTerminal | `/api/terminal/{id}` | DELETE | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TERMINAL, PermissionFunctionEnum.DELETE) | hub lineage 2025-06-15 |
| Relacsys Service | TerminalController | AssignPaymentMethods | `/api/terminal/{id}/payment-methods` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TERMINAL, PermissionFunctionEnum.PAYMENT_METHOD) | hub lineage 2025-06-15 |
| Relacsys Service | TerminalController | CheckItemSensor | `/api/terminal/{id}/check-item-sensor` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.DASHBOARD, PermissionFunctionEnum.CHECK_SENSOR) | hub lineage 2025-06-15 |
| Relacsys Service | TerminalController | GetDeviceInformation | `/api/terminal/{id}/get-device-information` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TERMINAL, PermissionFunctionEnum.GET_DEVICE_INFORMATION) | hub lineage 2025-06-15 |
| Relacsys Service | TransactionController | GetTransactions | `/api/transaction` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TRANSACTION, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | TransactionController | GetTransaction | `/api/transaction/{id}` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TRANSACTION, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | TransactionController | EndTransaction | `/api/transaction/{id}/end` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TRANSACTION, PermissionFunctionEnum.END) | hub lineage 2025-06-15 |
| Relacsys Service | TransactionController | GetPaymentLogs | `/api/transaction/{id}/payment-logs` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TRANSACTION, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | TransactionController | GetSubTransactions | `/api/transaction/{id}/sub-transactions` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TRANSACTION, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | TransactionController | GetTransactionLogs | `/api/transaction/{id}/logs` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TRANSACTION, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | TransactionController | GetTransactionSnapshots | `/api/transaction/{id}/snapshots` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TRANSACTION, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | TransactionController | MarkCollectOutstanding | `/api/transaction/{id}/mark-paid-outstanding` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TRANSACTION, PermissionFunctionEnum.MARK_PAID_OUTSTANDING) | hub lineage 2025-06-15 |
| Relacsys Service | TransactionController | EndSubTransaction | `/api/transaction/sub-transaction/{id}/end` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TRANSACTION, PermissionFunctionEnum.END) | hub lineage 2025-06-15 |
| Relacsys Service | TransactionController | GetSubTransaction | `/api/transaction/sub-transaction/{id}` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TRANSACTION, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | TransactionController | MarkTransactionRefunded | `/api/transaction/sub-transaction/{id}/mark-refunded` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TRANSACTION, PermissionFunctionEnum.MARK_REFUNDED) | hub lineage 2025-06-15 |
| Relacsys Service | TransactionController | MarkTransactionRefunding | `/api/transaction/sub-transaction/{id}/mark-pending-refund` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.TRANSACTION, PermissionFunctionEnum.MARK_PENDING_REFUND) | hub lineage 2025-06-15 |
| Relacsys Service | UserController | CreateUser | `/api/user` | POST | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.USER, PermissionFunctionEnum.CREATE) | hub lineage 2025-06-15 |
| Relacsys Service | UserController | UpdateUser | `/api/user/{id}` | PUT | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.USER, PermissionFunctionEnum.EDIT) | hub lineage 2025-06-15 |
| Relacsys Service | UserController | GetsUser | `/api/user` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.USER, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | UserController | GetUser | `/api/user/{id}` | GET | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.USER, PermissionFunctionEnum.VIEW) | hub lineage 2025-06-15 |
| Relacsys Service | UserController | DeleteUser | `/api/user/{id}` | DELETE | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.USER, PermissionFunctionEnum.DELETE) | hub lineage 2025-06-15 |
| Relacsys Service | UserController | DeleteAllUser | `/api/user` | DELETE | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.USER, PermissionFunctionEnum.DELETE) | hub lineage 2025-06-15 |
| Relacsys Service | UserController | UpdateStatus | `/api/user/status/{id}` | PATCH | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.USER, PermissionFunctionEnum.BLOCK) | hub lineage 2025-06-15 |
| Relacsys Service | UserController | UpdateAllStatus | `/api/user/status` | PATCH | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.USER, PermissionFunctionEnum.MASS) | hub lineage 2025-06-15 |
| Relacsys Service | UserController | ResetPass | `/api/user/reset-pass` | PATCH | APIAuthenKey(HeaderAuthEnum.user_token); APIPermission(PermissionControllerEnum.USER, PermissionFunctionEnum.RESET_PASSWORD) | hub lineage 2025-06-15 |
| Kiosk App Service | AdminController | GetInformationStaff | `/api/admin/adconsole-info` | GET | APIAuthenKey(HeaderKeyEnum.api_token); APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Kiosk App Service | AuthController | TerminalLogin | `/api/auth/terminal-login` | POST | APIAuthenKey(HeaderKeyEnum.terminal_id) | rental lineage 2024-06-29 |
| Kiosk App Service | AuthController | staffLogin | `/api/auth/staff-login` | POST | APIAuthenKey(HeaderKeyEnum.api_token) | rental lineage 2024-06-29 |
| Kiosk App Service | AuthController | VerifyAdminLogin | `/api/auth/verify-otp` | POST | APIAuthenKey(HeaderKeyEnum.api_token) | rental lineage 2024-06-29 |
| Kiosk App Service | AuthController | ServiceGetDataTerminal | `/api/auth/get-data-terminal` | GET | APIAuthenKey(HeaderKeyEnum.terminal_id) | rental lineage 2024-06-29 |
| Kiosk App Service | AuthController | Loginlog | `/api/auth/login-log` | POST | Unknown (no auth attribute on class or action) | rental lineage 2024-06-29 |
| Kiosk App Service | AuthController | Logout | `/api/auth/logout` | GET | APIAuthenKey(HeaderKeyEnum.api_token, HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Kiosk App Service | AuthController | UpdateCache | `/api/auth/update-cache` | POST | Unknown (no auth attribute on class or action) | rental lineage 2024-06-29 |
| Kiosk App Service | AuthController | ServiceOpenLocker | `/api/auth/service-open-locker` | POST | Unknown (no auth attribute on class or action) | rental lineage 2024-06-29 |
| Kiosk App Service | AuthController | Ablog | `/api/auth/ablog` | POST | Unknown (no auth attribute on class or action) | rental lineage 2024-06-29 |
| Kiosk App Service | LockerController | DisableLocker | `/api/locker/update-status` | POST | APIAuthenKey(HeaderKeyEnum.api_token); APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Kiosk App Service | LockerController | LockersList | `/api/locker/lockers` | GET | APIAuthenKey(HeaderKeyEnum.api_token); APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Kiosk App Service | LockerController | CheckLockerAvailable | `/api/locker/check-locker-available` | GET | APIAuthenKey(HeaderKeyEnum.api_token) | rental lineage 2024-06-29 |
| Kiosk App Service | LockerController | ReportLockerDoorOpening | `/api/locker/report-locker-door-opening` | POST | APIAuthenKey(HeaderKeyEnum.api_token) | rental lineage 2024-06-29 |
| Kiosk App Service | LogController | OpenLocker | `/api/log/open-locker` | POST | APIAuthenKey(HeaderKeyEnum.api_token); APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Kiosk App Service | LogController | TransactionLog | `/api/log/transaction-log` | POST | APIAuthenKey(HeaderKeyEnum.api_token) | rental lineage 2024-06-29 |
| Kiosk App Service | LogController | OpenLockerOffline | `/api/log/open-locker-offline` | POST | APIAuthenKey(HeaderKeyEnum.api_token) | rental lineage 2024-06-29 |
| Kiosk App Service | LogController | TransactionLogOffline | `/api/log/transaction-log-offline` | POST | APIAuthenKey(HeaderKeyEnum.api_token) | rental lineage 2024-06-29 |
| Kiosk App Service | LogController | SyncToken | `/api/log/sync-token` | POST | APIAuthenKey(HeaderKeyEnum.api_token) | rental lineage 2024-06-29 |
| Kiosk App Service | LogController | Ablog | `/api/log/ablog` | POST | APIAuthenKey(HeaderKeyEnum.api_token) | rental lineage 2024-06-29 |
| Kiosk App Service | MediaInfoController | GetAllCmsInfo | `/api/media-info/get-all-cms-info` | GET | APIAuthenKey(HeaderKeyEnum.api_token) | rental lineage 2024-06-29 |
| Kiosk App Service | MediaInfoController | GetMediaInfo | `/api/media-info/get-media-info` | POST | APIAuthenKey(HeaderKeyEnum.api_token) | rental lineage 2024-06-29 |
| Kiosk App Service | TerminalController | GetSetting | `/api/terminal/settings` | GET | APIAuthenKey(HeaderKeyEnum.api_token) | rental lineage 2024-06-29 |
| Kiosk App Service | TerminalController | TerminalMaintenance | `/api/terminal/maintenance` | POST | APIAuthenKey(HeaderKeyEnum.api_token, HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Kiosk App Service | TerminalController | TerminalActive | `/api/terminal/active` | POST | APIAuthenKey(HeaderKeyEnum.api_token, HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Kiosk App Service | TerminalController | CloseApp | `/api/terminal/close-app` | POST | APIAuthenKey(HeaderKeyEnum.api_token, HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Kiosk App Service | TerminalController | GetLockerSizes | `/api/terminal/list-locker-size` | GET | APIAuthenKey(HeaderKeyEnum.api_token) | rental lineage 2024-06-29 |
| Kiosk App Service | TerminalController | GetFaqs | `/api/terminal/faqs` | GET | APIAuthenKey(HeaderKeyEnum.api_token) | rental lineage 2024-06-29 |
| Kiosk App Service | TerminalController | GetTemperatureLevels | `/api/terminal/temperature-levels` | GET | APIAuthenKey(HeaderKeyEnum.api_token) | rental lineage 2024-06-29 |
| Kiosk App Service | TerminalController | NotifromKiosk | `/api/terminal/noti-from-kiosk` | POST | APIAuthenKey(HeaderKeyEnum.api_token) | rental lineage 2024-06-29 |
| Kiosk App Service | TransactionController | ChangeLocker | `/api/trans/change-locker` | POST | APIAuthenKey(HeaderKeyEnum.api_token, HeaderKeyEnum.user_token); APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Kiosk App Service | TransactionController | GetTransactionByTrackingNo | `/api/trans/check-tracking-no` | POST | APIAuthenKey(HeaderKeyEnum.api_token, HeaderKeyEnum.user_token); APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Kiosk App Service | TransactionController | VerifyTransactionByTrackingNo | `/api/trans/verify-tracking-no` | POST | APIAuthenKey(HeaderKeyEnum.api_token, HeaderKeyEnum.user_token); APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Kiosk App Service | TransactionController | UpdateCaptureSignInfo | `/api/trans/update-capture-sign-info` | POST | APIAuthenKey(HeaderKeyEnum.api_token, HeaderKeyEnum.user_token); APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Kiosk App Service | TransactionController | GetTransactionInfo | `/api/trans/transaction-info` | POST | APIAuthenKey(HeaderKeyEnum.api_token, HeaderKeyEnum.user_token); APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Kiosk App Service | TransactionController | ConfirmCollect | `/api/trans/confirm-collect` | POST | APIAuthenKey(HeaderKeyEnum.api_token, HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Kiosk App Service | TransactionController | CustomerSurvey | `/api/trans/rating` | POST | APIAuthenKey(HeaderKeyEnum.api_token, HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Kiosk App Service | TransactionController | GetTransactionList | `/api/trans/transaction-list` | GET | APIAuthenKey(HeaderKeyEnum.api_token, HeaderKeyEnum.user_token); APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Kiosk App Service | TransactionController | ConfirmRetrieve | `/api/trans/confirm-retrieve` | POST | APIAuthenKey(HeaderKeyEnum.api_token, HeaderKeyEnum.user_token); APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Kiosk App Service | TransactionController | GetAvailabilityLocker | `/api/trans/availability-locker` | GET | APIAuthenKey(HeaderKeyEnum.api_token, HeaderKeyEnum.user_token); APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Kiosk App Service | TransactionController | ConfirmDeposit | `/api/trans/confirm-deposit` | POST | APIAuthenKey(HeaderKeyEnum.api_token, HeaderKeyEnum.user_token); APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Kiosk App Service | UploadController | TransactionImage | `/api/upload/transaction-image` | POST | Unknown (no auth attribute on class or action) | rental lineage 2024-06-29 |
| Kiosk App Service | UploadController | LoginLogImage | `/api/upload/loginlog-image` | POST | Unknown (no auth attribute on class or action) | rental lineage 2024-06-29 |
| Kiosk App Service | UploadController | EcoLog | `/api/upload/eco-image` | POST | Unknown (no auth attribute on class or action) | rental lineage 2024-06-29 |
| Interop | WeatherForecastController | Get | `[controller]` | GET | Unknown (no auth attribute on class or action) | rental lineage 2024-06-29 |
| Relacsys Service | AuthController | UserLogin | `/api/auth/user-login` | POST | Unknown (enum argument not transcribed) | rental lineage 2024-06-29 |
| Relacsys Service | AuthController | RefreshToken | `/api/auth/refresh-token` | POST | Unknown (enum argument not transcribed) | rental lineage 2024-06-29 |
| Relacsys Service | AuthController | UserUpdatePass | `/api/auth/user-update-pass` | POST | Unknown (enum argument not transcribed) | rental lineage 2024-06-29 |
| Relacsys Service | AuthController | ForgotPassword | `/api/auth/forgot-password` | POST | Unknown (enum argument not transcribed) | rental lineage 2024-06-29 |
| Relacsys Service | AuthController | Logout | `/api/auth/logout` | POST | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | AuthController | StartSystem | `/api/auth/start-system` | GET | Unknown (no auth attribute on class or action) | rental lineage 2024-06-29 |
| Relacsys Service | AuthController | DecryptionValue | `/api/auth/decryption-value` | GET | Unknown (no auth attribute on class or action) | rental lineage 2024-06-29 |
| Relacsys Service | AuthController | EncryptionValue | `/api/auth/encryption-value` | GET | Unknown (no auth attribute on class or action) | rental lineage 2024-06-29 |
| Relacsys Service | AuthController | CheckTokenResetPass | `/api/auth/check-token-reset-pass` | GET | Unknown (enum argument not transcribed) | rental lineage 2024-06-29 |
| Relacsys Service | AuthController | GetPasswordPolicy | `/api/auth/get-password-policy` | GET | Unknown (no auth attribute on class or action) | rental lineage 2024-06-29 |
| Relacsys Service | BasicController | GetBasicGroupPermissions | `/api/basic/get-basic-group-permissions` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | BasicController | GetBasicLockersSizes | `/api/basic/get-basic-locker-sizes` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | BasicController | GetBasicBlocks | `/api/basic/get-basic-blocks` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | BasicController | GetBasicCurrencies | `/api/basic/get-basic-currencies` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | BasicController | GetBasicPackages | `/api/basic/get-basic-packages` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | BasicController | GetBasicLocation | `/api/basic/get-basic-location` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | BasicController | GetLockerBasicData | `/api/basic/get-basic-locker` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | BasicController | GetBasicDataUsers | `/api/basic/get-basic-user` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | BasicController | GetBasicLocationDedicated | `/api/basic/get-basic-location-dedicated` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | BasicController | GetBasicTerminalDedicated | `/api/basic/get-basic-terminal-dedicated` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | BasicController | GetBasicTerminalBygroupId | `/api/basic/get-basic-terminal-by-group-id` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | BasicController | UpdateUser | `/api/basic/update-user` | PATCH | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | BasicController | GetWorkFlowSetting | `/api/basic/get-work-flow-setting` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | BasicController | GetPasswordPolicySetting | `/api/basic/get-password-policy-setting` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | BasicController | GetLockerTemplate | `/api/basic/get-locker-template` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER, PermissionFunctionEnum.IMPORT) | rental lineage 2024-06-29 |
| Relacsys Service | BasicController | GetLockerTemplatesReady | `/api/basic/get-locker-templates-ready` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER, PermissionFunctionEnum.IMPORT) | rental lineage 2024-06-29 |
| Relacsys Service | BasicController | GetAvailableLockerSizes | `/api/basic/available-locker-sizes` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | BasicController | GetLockersByTerminal | `/api/basic/locker-diagram` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | BasicController | GetSendMethods | `/api/basic/get-send-methods` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | BasicController | GetTerminalBasicData | `/api/basic/get-terminal-basic-data` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | BlockController | GetBlocks | `/api/block/get-blocks` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | CmsController | CreateCms | `/api/cms/create-cms` | POST | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | CmsController | GetCmsById | `/api/cms/get-cms-by-id` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | CmsController | UpdateCms | `/api/cms/update-cms` | PUT | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | CmsController | UpdateTerminalsToCms | `/api/cms/update-terminals-to-cms` | PUT | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | CmsController | DeleteCms | `/api/cms/delete-cms` | DELETE | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | CmsController | RedeliverMedia | `/api/cms/re-deliver-media` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | CurrencyController | CreateCurrency | `/api/currency/create` | POST | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | CurrencyController | GetCurrencies | `/api/currency/get` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | CurrencyController | UpdateCurrency | `/api/currency/update` | PUT | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | CurrencyController | RemoveCurrency | `/api/currency/delete` | DELETE | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | DashboardController | GetActiveParcelsInfo | `/api/dashboard/get-active-parcels-info` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.DASHBOARD, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | DashboardController | GetLockerUtilizationInfo | `/api/dashboard/get-locker-utilization-info` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.DASHBOARD, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | FrequentlyAskedQuestionController | CreateFAQ | `/api/faq/create-faq` | POST | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | FrequentlyAskedQuestionController | GetFAQs | `/api/faq/get-faqs` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | FrequentlyAskedQuestionController | GetFAQ | `/api/faq/get-faq` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | FrequentlyAskedQuestionController | UpdateFAQ | `/api/faq/update-faq` | PUT | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | FrequentlyAskedQuestionController | DeleteFAQ | `/api/faq/delete-faq` | DELETE | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | GroupPermissionController | GetGroupPermissions | `/api/group-permission/get-group-permissions` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.GROUP, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | GroupPermissionController | CreateGroupPermission | `/api/group-permission/create-group-permission` | POST | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.GROUP, PermissionFunctionEnum.CREATE) | rental lineage 2024-06-29 |
| Relacsys Service | GroupPermissionController | UpdateGroupPermission | `/api/group-permission/update-group-permission` | PUT | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.GROUP, PermissionFunctionEnum.EDIT) | rental lineage 2024-06-29 |
| Relacsys Service | GroupPermissionController | GetGroupPermission | `/api/group-permission/get-group-permission` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.GROUP, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | GroupPermissionController | DeleteGroupPermission | `/api/group-permission/delete-group-permission` | DELETE | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.GROUP, PermissionFunctionEnum.DELETE) | rental lineage 2024-06-29 |
| Relacsys Service | GroupPermissionController | GetTermianalInGroup | `/api/group-permission/get-terminal-in-group` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | LocationController | GetLocations | `/api/location/get-locations` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LOCATION, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | LocationController | GetLocation | `/api/location/get-location` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LOCATION, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | LocationController | GetLocationUrl | `/api/location/get-location-url` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | LocationController | GetTerminalUrl | `/api/location/get-terminal-url` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | LocationController | GetListPinCodeExport | `/api/location/get-list-pin-code-export` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | LocationController | CreateLocation | `/api/location/create-location` | POST | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LOCATION, PermissionFunctionEnum.CREATE) | rental lineage 2024-06-29 |
| Relacsys Service | LocationController | AddTerminalLocationDetail | `/api/location/add-terminal-location-detail` | POST | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LOCATION, PermissionFunctionEnum.CREATE) | rental lineage 2024-06-29 |
| Relacsys Service | LocationController | UpdateLocation | `/api/location/update-location` | PUT | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LOCATION, PermissionFunctionEnum.EDIT) | rental lineage 2024-06-29 |
| Relacsys Service | LocationController | UpdateLocationRentalInfo | `/api/location/update-location-rental-info` | PUT | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | LocationController | UpdateTerminalAccessCodeLocationDetail | `/api/location/update-terminal-access-code-location-detail` | PUT | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | LocationController | GeneratePins | `/api/location/generate-pins` | PUT | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | LocationController | RemoveTerminal | `/api/location/remove-terminal` | DELETE | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | LocationController | DeleteLocation | `/api/location/delete-location` | DELETE | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LOCATION, PermissionFunctionEnum.DELETE) | rental lineage 2024-06-29 |
| Relacsys Service | LockerController | CreateLockers | `/api/locker/create-lockers` | POST | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER, PermissionFunctionEnum.IMPORT) | rental lineage 2024-06-29 |
| Relacsys Service | LockerController | GetLockersByTerminal | `/api/locker/get-lockers` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | LockerController | GetLockersForTableByTerminal | `/api/locker/get-lockers-for-table` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | LockerController | DeleteLocker | `/api/locker/delete-locker` | DELETE | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER, PermissionFunctionEnum.DELETE) | rental lineage 2024-06-29 |
| Relacsys Service | LockerController | UpdateLocker | `/api/locker/update-locker` | PUT | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER, PermissionFunctionEnum.EDIT) | rental lineage 2024-06-29 |
| Relacsys Service | LockerController | ActiveLocker | `/api/locker/active-locker` | PATCH | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER, PermissionFunctionEnum.EDIT) | rental lineage 2024-06-29 |
| Relacsys Service | LockerController | UpdateDemensionLocker | `/api/locker/update-dimension-locker` | PATCH | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER, PermissionFunctionEnum.EDIT) | rental lineage 2024-06-29 |
| Relacsys Service | LockerSizeController | CreateLockerSize | `/api/lockersize/create-locker-size` | POST | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER_SIZE, PermissionFunctionEnum.CREATE) | rental lineage 2024-06-29 |
| Relacsys Service | LockerSizeController | GetLockersSizes | `/api/lockersize/get-locker-sizes` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER_SIZE, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | LockerSizeController | UpdateLockerSize | `/api/lockersize/update-locker-size` | PUT | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER_SIZE, PermissionFunctionEnum.EDIT) | rental lineage 2024-06-29 |
| Relacsys Service | LockerSizeController | GetLockersSize | `/api/lockersize/get-locker-size` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER_SIZE, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | LockerSizeController | DeleteLockerSize | `/api/lockersize/delete-locker-size` | DELETE | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LOCKER_SIZE, PermissionFunctionEnum.DELETE) | rental lineage 2024-06-29 |
| Relacsys Service | LockerTemplateController | CreateLockerTemplate | `/api/locker-template/create-locker-template` | POST | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LAYOUT_TOOL, PermissionFunctionEnum.CREATE) | rental lineage 2024-06-29 |
| Relacsys Service | LockerTemplateController | GetLockerTemplates | `/api/locker-template/get-locker-templates` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LAYOUT_TOOL, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | LockerTemplateController | GetLockerTemplate | `/api/locker-template/get-locker-template` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LAYOUT_TOOL, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | LockerTemplateController | UpdateLockerTemplate | `/api/locker-template/update-locker-template` | PATCH | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LAYOUT_TOOL, PermissionFunctionEnum.EDIT) | rental lineage 2024-06-29 |
| Relacsys Service | LockerTemplateController | UpdateLockerTemplateData | `/api/locker-template/update-locker-template-data` | PATCH | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LAYOUT_TOOL, PermissionFunctionEnum.EDIT) | rental lineage 2024-06-29 |
| Relacsys Service | LockerTemplateController | DeleteLockerTemplate | `/api/locker-template/delete-locker-template` | DELETE | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.LAYOUT_TOOL, PermissionFunctionEnum.DELETE) | rental lineage 2024-06-29 |
| Relacsys Service | LogController | OpenLocker | `/api/log/open-locker` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.VIEW_LOG, PermissionFunctionEnum.LOCKER) | rental lineage 2024-06-29 |
| Relacsys Service | LogController | GetAlarmLogs | `/api/log/get-alarm-logs` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.VIEW_LOG, PermissionFunctionEnum.ABNORMALITY) | rental lineage 2024-06-29 |
| Relacsys Service | LogController | GetSystemLogs | `/api/log/get-system-logs` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.VIEW_LOG, PermissionFunctionEnum.ACTIVITY) | rental lineage 2024-06-29 |
| Relacsys Service | MediaInfoController | GetMediaInfoByCampaign | `/api/media-info/get-media-info-by-campaign` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | MediaInfoController | UpdateMediasToCms | `/api/media-info/update-medias-to-cms` | PUT | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | MediaInfoController | UploadFile | `/api/media-info/upload-file` | POST | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | MediaInfoController | CreateFolder | `/api/media-info/create-folder` | POST | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | MediaInfoController | DeleteFolder | `/api/media-info/delete-folder` | POST | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | MediaInfoController | DeleteMedia | `/api/media-info/delete-media` | POST | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | MediaInfoController | GetMediaCMS | `/api/media-info/get-media-cms` | POST | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | NotificationController | UpdateNotification | `/api/notification/update-notification` | PUT | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.NOTIFICATION_TEMPLATE, PermissionFunctionEnum.EDIT) | rental lineage 2024-06-29 |
| Relacsys Service | NotificationController | GetNotification | `/api/notification/get-notification-detail` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.NOTIFICATION_TEMPLATE, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | NotificationController | GetNotification | `/api/notification/get-notification` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.NOTIFICATION_TEMPLATE, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | NotificationController | TestNotification | `/api/notification/test-notification` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | PackageController | CreatePackageBase | `/api/package-price/create-package` | POST | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | PackageController | ImportPackages | `/api/package-price/create-packages` | POST | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | PackageController | UpdatePackage | `/api/package-price/update-package` | PUT | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | PackageController | GetPackageBases | `/api/package-price/get-packages` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | PackageController | DeletePackage | `/api/package-price/delete-package` | DELETE | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | PaymentMethodController | GetPaymentMethods | `/api/payment-method/get` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | PaymentMethodController | CreatePaymentMethod | `/api/payment-method/create` | POST | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | PaymentMethodController | DeletePaymentMethod | `/api/payment-method/delete` | DELETE | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | PaymentMethodController | UpdatePaymentMethod | `/api/payment-method/update` | PUT | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | PaymentMethodController | GetPaymentMethodDetail | `/api/payment-method/get-payment-method-detail` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | PortalController | CustomerLogin | `/api/portal/login` | POST | APIAuthenKey(HeaderKeyEnum.device_token) | rental lineage 2024-06-29 |
| Relacsys Service | PortalController | CreateTraction | `/api/portal/rental-locker` | POST | APIAuthenKey(HeaderKeyEnum.customer_token) | rental lineage 2024-06-29 |
| Relacsys Service | PortalController | CheckPaymentStatus | `/api/portal/payment-status` | POST | APIAuthenKey(HeaderKeyEnum.customer_token) | rental lineage 2024-06-29 |
| Relacsys Service | PortalController | GetPublicLocations | `/api/portal/locations` | GET | Unknown (no auth attribute on class or action) | rental lineage 2024-06-29 |
| Relacsys Service | PortalController | GetLocationDetail | `/api/portal/location-detail` | GET | Unknown (no auth attribute on class or action) | rental lineage 2024-06-29 |
| Relacsys Service | PortalController | GetTerminals | `/api/portal/terminals` | GET | APIAuthenKey(HeaderKeyEnum.customer_token) | rental lineage 2024-06-29 |
| Relacsys Service | PortalController | GetTerminalDetail | `/api/portal/terminal-detail` | GET | Unknown (no auth attribute on class or action) | rental lineage 2024-06-29 |
| Relacsys Service | PortalController | GetPackages | `/api/portal/packages` | GET | APIAuthenKey(HeaderKeyEnum.customer_token) | rental lineage 2024-06-29 |
| Relacsys Service | PortalController | GetTransactionsHistory | `/api/portal/transactions-history` | GET | APIAuthenKey(HeaderKeyEnum.customer_token) | rental lineage 2024-06-29 |
| Relacsys Service | PortalController | GetTransactionDetail | `/api/portal/transaction-detail` | GET | APIAuthenKey(HeaderKeyEnum.customer_token) | rental lineage 2024-06-29 |
| Relacsys Service | SendMethodController | CreateSendMethod | `/api/send-method/create-send-method` | POST | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.NOTIFICATION_DRIVER, PermissionFunctionEnum.CREATE) | rental lineage 2024-06-29 |
| Relacsys Service | SendMethodController | UpdateSendMethod | `/api/send-method/update-send-method` | PUT | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.NOTIFICATION_DRIVER, PermissionFunctionEnum.EDIT) | rental lineage 2024-06-29 |
| Relacsys Service | SendMethodController | GetSendMethod | `/api/send-method/get-send-method` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.NOTIFICATION_DRIVER, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | SendMethodController | GetSendMethodDetail | `/api/send-method/get-send-method-detail` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.NOTIFICATION_DRIVER, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | SendMethodController | DeleteSendMethod | `/api/send-method/delete-send-method` | DELETE | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.NOTIFICATION_DRIVER, PermissionFunctionEnum.DELETE) | rental lineage 2024-06-29 |
| Relacsys Service | SettingController | GetKioskAppSettings | `/api/setting/get-kiosk-app-setting` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.SETTING, PermissionFunctionEnum.KIOSK) | rental lineage 2024-06-29 |
| Relacsys Service | SettingController | UpdateKioskAppSetting | `/api/setting/update-kiosk-app-setting` | PUT | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.SETTING, PermissionFunctionEnum.KIOSK) | rental lineage 2024-06-29 |
| Relacsys Service | SettingController | GetWorkFlowSettings | `/api/setting/get-work-flow-setting` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.SETTING, PermissionFunctionEnum.WORKFLOW) | rental lineage 2024-06-29 |
| Relacsys Service | SettingController | UpdateWorkFlowSetting | `/api/setting/update-work-flow-setting` | PUT | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.SETTING, PermissionFunctionEnum.WORKFLOW) | rental lineage 2024-06-29 |
| Relacsys Service | SettingController | GeSystemSettings | `/api/setting/get-system-setting` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.SETTING, PermissionFunctionEnum.SYSTEM) | rental lineage 2024-06-29 |
| Relacsys Service | SettingController | UpdateSystemSetting | `/api/setting/update-system-setting` | PUT | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.SETTING, PermissionFunctionEnum.SYSTEM) | rental lineage 2024-06-29 |
| Relacsys Service | SettingController | ExecutePasswordPolicy | `/api/setting/execute-password-policy` | POST | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.SETTING, PermissionFunctionEnum.PASSWORD_POLICY) | rental lineage 2024-06-29 |
| Relacsys Service | SettingController | GetPasswordPolicySettings | `/api/setting/get-password-policy-setting` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.SETTING, PermissionFunctionEnum.PASSWORD_POLICY) | rental lineage 2024-06-29 |
| Relacsys Service | SettingController | UpdatePasswordSetting | `/api/setting/update-password-policy-setting` | PUT | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.SETTING, PermissionFunctionEnum.PASSWORD_POLICY) | rental lineage 2024-06-29 |
| Relacsys Service | TerminalController | CreateTerminal | `/api/terminal/create-terminal` | POST | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.TERMINAL, PermissionFunctionEnum.CREATE) | rental lineage 2024-06-29 |
| Relacsys Service | TerminalController | GetTerminals | `/api/terminal/get-terminals` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.TERMINAL, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | TerminalController | DeleteTerminal | `/api/terminal/delete-terminal` | DELETE | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.TERMINAL, PermissionFunctionEnum.DELETE) | rental lineage 2024-06-29 |
| Relacsys Service | TerminalController | UpdateTerminal | `/api/terminal/update-terminal` | PUT | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.TERMINAL, PermissionFunctionEnum.EDIT) | rental lineage 2024-06-29 |
| Relacsys Service | TerminalController | GetSettingByTerminal | `/api/terminal/get-setting-by-terminal` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.TERMINAL, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | TerminalController | UpdateKioskAppSetting | `/api/terminal/update-kiosk-app-setting` | PUT | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.TERMINAL, PermissionFunctionEnum.EDIT) | rental lineage 2024-06-29 |
| Relacsys Service | TerminalController | ResetKioskAppSetting | `/api/terminal/reset-kiosk-app-setting` | PUT | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.TERMINAL, PermissionFunctionEnum.EDIT) | rental lineage 2024-06-29 |
| Relacsys Service | TransactionController | GetTransaction | `/api/transaction/get-transaction` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.TRANSACTION, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | TransactionController | GetTabSelectEvent | `/api/transaction/get-tab-select-event` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.TRANSACTION, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | TransactionController | EndTransaction | `/api/transaction/end-transaction` | POST | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.TRANSACTION, PermissionFunctionEnum.END) | rental lineage 2024-06-29 |
| Relacsys Service | TransactionController | GetTransactions | `/api/transaction/get-transactions` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.TRANSACTION, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | TransactionController | GetLockersByTerminal | `/api/transaction/get-lockers` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.TRANSACTION, PermissionFunctionEnum.CREATE) | rental lineage 2024-06-29 |
| Relacsys Service | TransactionController | MarkAsDoneTransactions | `/api/transaction/mark-as-done-transactions` | PUT | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | TransactionController | MarkAsDoneTransactionsByLocation | `/api/transaction/mark-as-done-transactions-by-location` | PUT | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | TransactionController | GetSensitiveData | `/api/transaction/get-sensitive-data` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | UserController | CreateUser | `/api/user/CreateUser` | POST | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.USER, PermissionFunctionEnum.CREATE) | rental lineage 2024-06-29 |
| Relacsys Service | UserController | GetUser | `/api/user/GetUser` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | UserController | GetUserDetail | `/api/user/get-user-detail` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.USER, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | UserController | GetUsers | `/api/user/GetUsers` | GET | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.USER, PermissionFunctionEnum.VIEW) | rental lineage 2024-06-29 |
| Relacsys Service | UserController | DeleteUser | `/api/user/DeleteUser` | DELETE | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.USER, PermissionFunctionEnum.DELETE) | rental lineage 2024-06-29 |
| Relacsys Service | UserController | UpdateUser | `/api/user/UpdateUser` | PUT | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.USER, PermissionFunctionEnum.EDIT) | rental lineage 2024-06-29 |
| Relacsys Service | UserController | UpdatePassword | `/api/user/update-password` | PATCH | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | UserController | UpdateStatus | `/api/user/update-status` | PATCH | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.USER, PermissionFunctionEnum.BLOCK) | rental lineage 2024-06-29 |
| Relacsys Service | UserController | UpdateAllStatus | `/api/user/update-all-status` | PATCH | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.USER, PermissionFunctionEnum.MASS) | rental lineage 2024-06-29 |
| Relacsys Service | UserController | DeleteAll | `/api/user/delete-all` | DELETE | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.USER, PermissionFunctionEnum.MASS) | rental lineage 2024-06-29 |
| Relacsys Service | UserController | ResetPass | `/api/user/reset-pass` | PATCH | APIAuthenKey(HeaderKeyEnum.user_token); APIPermission(PermissionControllerEnum.USER, PermissionFunctionEnum.RESET_PASSWORD) | rental lineage 2024-06-29 |
| Relacsys Service | UserController | GetPermissionAccept | `/api/user/get-permission-accept` | GET | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | UserController | UpdateAvatar | `/api/user/update-avatar` | PUT | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | UserController | CustomMenu | `/api/user/custom-menu` | PATCH | APIAuthenKey(HeaderKeyEnum.user_token) | rental lineage 2024-06-29 |
| Relacsys Service | WebhookController | PaymentWebhookTwo | `/api/webhook/stripe-payment` | POST | Unknown (no auth attribute on class or action) | rental lineage 2024-06-29 |

## 4. Table 2: Planned platform APIs

Table 2 lists 12 planned endpoints with method, path, module, and description. The Auth column states the proposed design from ADR-010 and ADR-011. Status per row: Proposed.

| Method | Endpoint | Module (source) | Description (source) | Auth (proposed design) |
|---|---|---|---|---|
| POST | /api/v1/tenants | Tenants | Create tenant | JWT + MFA (ADR-010); RBAC (ADR-011) |
| GET | /api/v1/tenants/{id} | Tenants | Get tenant | JWT + MFA (ADR-010); RBAC (ADR-011) |
| PUT | /api/v1/tenants/{id} | Tenants | Update tenant | JWT + MFA (ADR-010); RBAC (ADR-011) |
| DELETE | /api/v1/tenants/{id} | Tenants | Delete tenant | JWT + MFA (ADR-010); RBAC (ADR-011) |
| GET | /api/v1/sites | Facilities | List sites | JWT + MFA (ADR-010); RBAC (ADR-011) |
| POST | /api/v1/sites | Facilities | Create site | JWT + MFA (ADR-010); RBAC (ADR-011) |
| GET | /api/v1/assignments | Assignment | List assignments | JWT + MFA (ADR-010); RBAC (ADR-011) |
| POST | /api/v1/assignments | Assignment | Create assignment | JWT + MFA (ADR-010); RBAC (ADR-011) |
| POST | /api/v1/access/validate | Access | Validate credential | JWT + MFA (ADR-010); RBAC (ADR-011) |
| GET | /api/v1/telemetry | Telemetry | Query telemetry | JWT + MFA (ADR-010); RBAC (ADR-011) |
| POST | /api/v1/notifications/send | Notifications | Send notification | JWT + MFA (ADR-010); RBAC (ADR-011) |
| POST | /api/v1/webhooks | Integrations | Register webhook | JWT + MFA (ADR-010); RBAC (ADR-011) |

## 5. Commented-out controllers (excluded from Table 1)

You find 11 controller files with comment markers on code lines and no active route. The Controller column gives the file base name. The route column gives the commented class route base from the source text. Status per row: Unknown for runtime behavior, Implemented for file presence at the lineage date.

| Controller | Commented class route base in file | Source | Status |
|---|---|---|---|
| CollectController | api/collect | hub lineage 2025-06-15 | Unknown (file present, all lines commented out) |
| DepositController | api/deposit | hub lineage 2025-06-15 | Unknown (file present, all lines commented out) |
| RetrieveController | api/retrieve | hub lineage 2025-06-15 | Unknown (file present, all lines commented out) |
| RatingReportController | api/rating-report | hub lineage 2025-06-15 | Unknown (file present, all lines commented out) |
| ConsumerController | api/consumer | rental lineage 2024-06-29 | Unknown (file present, all lines commented out) |
| EmergencyConsumerOpenController | api/eco | rental lineage 2024-06-29 | Unknown (file present, all lines commented out) |
| InventoryTransactionController | api/inventory-transaction | rental lineage 2024-06-29 | Unknown (file present, all lines commented out) |
| ItemController | api/item | rental lineage 2024-06-29 | Unknown (file present, all lines commented out) |
| LspController | api/lsp | rental lineage 2024-06-29 | Unknown (file present, all lines commented out) |
| ReturnItemController | api/return | rental lineage 2024-06-29 | Unknown (file present, all lines commented out) |
| X509CertificatesController | api/x509 | rental lineage 2024-06-29 | Unknown (file present, all lines commented out) |

Two APIBaseController files in the rental tree declare a base class and no routed action. Rental count check: 33 active controller files plus 7 commented-out files plus 2 base controller files gives 42 controller files in the rental tree.

## 6. Data schemas, errors, and security notes

You take canonical entity names from the [data model](../03-architecture/data-model.md). Per-action request and response field lists stay Unknown apart from the patterns in Section 2 and the route tokens in Table 1. ADR-009 gives AES-256 for sensitive fields, Status: Proposed. SRS NFR-010 gives TLS 1.3, Status: Proposed, in the [SRS](../01-requirements/srs.md). Log redaction rules stay Unknown.

## 7. Change and version policy

Sources state no deprecation notice period, support window, or change request route for either surface. You mark operational change policy Unknown. The Backend Engineer owns the policy text before release. You version breaking changes per the template rule.

## Traceability and status note

You trace Table 1 rows via the Source tag and the [source freeze manifest](../10-maintenance/source-freeze-manifest.md) Sections 6 and 8. You trace Table 2 rows to ADR-001, ADR-002, ADR-010, and ADR-011 in the [ADR index](../03-architecture/adr-index.md) and to the [SAD](../03-architecture/sad.md). Planned endpoints carry Proposed status. The SAD records the auth equivalence question as Contradictory. Table 2 paths restate `/api/v1/` paths from a source dated 2026-08-29. Table 1 paths carry no version segment. Restated 2026-12-15.

## Appendix A. Evidence

- Lineages: Legacy code contributes hub lineage 2025-06-15 (locker hub projects, net8.0) and rental lineage 2024-06-29 (lockerrental projects, net6.0).
- Coverage: Table 1 covers 412 actions (204 hub lineage, 208 rental lineage). Section 5 covers 11 commented-out controller files. Table 2 covers 12 planned endpoints.
- Groups sampled in the correction pass: hub Kiosk App Service controllers AuthController and TransactionController; hub Relacsys Service controllers UserController and CurrencyController; rental kiosk AuthController; rental Relacsys PortalController; hub Helper AuthHelper files APIAuthenKey and AuthManager; hub Model type ApiJsonResult. Sample constructors name service interfaces IAuthService, ITransactionService, IUserService, ICurrencyService, IJWTService, and IBookingServicev2.
- You find full controller and service file paths in the [source freeze manifest](../10-maintenance/source-freeze-manifest.md).
