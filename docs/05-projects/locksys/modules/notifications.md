# Notification Engine (Epic 12)

Requirements FR-067 through FR-072. Stories 12.1 through 12.6. Status: Proposed. SSSS trees hold notification controllers, templates, and queue entities. The manifest lists no SendGrid, Twilio, or push controller by channel name, so channel delivery behaviour stays Proposed.

## Purpose

The notification engine tells users, staff, and external systems about locker events. It sends email, SMS, push, webhook, and in-app messages, renders them from templates, tracks delivery, and honours user preferences and opt-outs. The module PRD also plans WhatsApp Business and Slack channels, scheduled notifications, quiet hours, and delivery analytics. No FR in FR-067 through FR-072 covers WhatsApp, Slack, scheduling, or analytics, so this file records them as open scope in the contradictions section.

## Actors

| Actor | Inventory ID | Role in this module | Source |
|---|---|---|---|
| Customer / Member | ACT-04 | Receives notifications and configures channel preferences | Module PRD persona table |
| Tenant Admin | ACT-02 | Configures templates, delivery settings, and analytics views | Module PRD persona table |
| Staff Operator | None in inventory (ACT-12 Support Agent is a separate secondary actor) | Receives operational alerts and sends manual notifications | Module PRD persona table |
| Platform Admin | ACT-01 | Monitors delivery health and channel configuration | Module PRD persona table |

## Restated requirements

| ID | Statement | Priority | Story | Ideals source | Status |
|---|---|---|---|---|---|
| FR-067 | System must send email notifications | Must | 12.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-067.md` | Proposed |
| FR-068 | System must send SMS notifications | Must | 12.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-068.md` | Proposed |
| FR-069 | System must send push notifications | Should | 12.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-069.md` | Proposed |
| FR-070 | System must send webhook notifications | Must | 12.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-070.md` | Implemented (presence, behaviour unverified) |
| FR-071 | System must send in-app notifications | Must | 12.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-071.md` | Proposed |
| FR-072 | System must manage notification templates | Should | 12.1, 12.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-072.md` | Implemented (presence, behaviour unverified) |

## Use cases

| Use case | Title | Story | Ideals source |
|---|---|---|---|
| UC-12.1 | Email Notifications via SendGrid | 12.1 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.1.md` |
| UC-12.2 | SMS Notifications via Twilio | 12.2 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.2.md` |
| UC-12.3 | Push Notifications | 12.3 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.3.md` |
| UC-12.4 | Webhook Notifications | 12.4 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.4.md` |
| UC-12.5 | In-App Notifications via SignalR | 12.5 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.5.md` |
| UC-12.6 | Notification Template Management | 12.6 | `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/UC-12.6.md` |

## Acceptance criteria

### FR-067 Send email notifications (story 12.1)

- The system sends email within 30 seconds of the trigger event.
- The system sends HTML and text versions of each email.
- The system honours unsubscribe requests.
- The system tracks email delivery.

### FR-068 Send SMS notifications (story 12.2)

- The system sends SMS within 60 seconds of the trigger event.
- The system confirms SMS delivery.
- The system honours SMS opt-out requests.
- The system tracks SMS cost.

### FR-069 Send push notifications (story 12.3)

- The system sends push notifications within 10 seconds.
- The system supports iOS and Android platforms.
- The system updates notification badges.
- The system tracks push delivery.

### FR-070 Send webhook notifications (story 12.4)

- The system sends webhook notifications within 30 seconds.
- The system signs webhook payloads.
- The system retries failed deliveries with backoff.
- The system keeps webhook delivery history.

### FR-071 Send in-app notifications (story 12.5)

- The system delivers in-app notifications in real time.
- The system tracks read and unread status.
- The system provides a notification centre.
- The system lets users manage notification preferences.

### FR-072 Manage notification templates (stories 12.1, 12.6)

- The system supports template CRUD.
- The system interpolates template variables.
- The system offers template preview.
- The system keeps template version history.

## SSSS evidence

Scoped trees hold notification controllers and entities from 2024-06-29 through 2025-06-15. Presence proves files exist at each lineage date. Nobody verified channel delivery, template rendering, or queue processing.

| SSSS path | Lineage date | Status | Supports |
|---|---|---|---|
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/NotificationTempleteController.cs` (`NotificationTemplateController`) | 2025-06-15 | Implemented (presence) | FR-072 |
| `SSSS/Intern/Mar-24-2025/api-server-locker-hub/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/NotificationTempleteController.cs` (`NotificationTemplateController`) | 2025-03-24 | Implemented (presence, historical) | FR-072 |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/NotificationController.cs` | 2025-06-15 | Implemented (presence) | FR-067 through FR-071 (adjacent) |
| `SSSS/Intern/June-29th-2024/lockerrental/sl_APIs_Relacsys.Controller/Controller/NotificationController.cs` | 2024-06-29 | Implemented (presence, historical) | FR-067 through FR-071 (adjacent) |
| `SSSS/Intern/June-15-2025/locker-rental-apis/sl_APIs_Relacsys.Controller/Controller/WebhookController.cs` | 2025-06-15 | Implemented (presence) | FR-070; see also integrations module FR-079 |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/NotificationTemplate.cs` | 2025-06-15 | Implemented (presence) | FR-072 |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/NotificationWaitSend.cs` | 2025-06-15 | Implemented (presence) | FR-067 through FR-071 (queue adjacent) |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/library/Entity/Entities/LogEntity/SmsLog.cs` | 2025-06-15 | Implemented (presence, adjacent only) | FR-068 |
| `SSSS/Intern/June-15-2025/locker-hub-apis/Solution_NET_APIs_SPLL/src/APIs_Relacsys_Service/Controllers/SendMethodController.cs` | 2025-06-15 | Implemented (presence, adjacent only) | FR-067 through FR-071 (channel config adjacent) |

No scoped tree lists a controller the manifest names for SendGrid email, Twilio SMS, push delivery, or SignalR in-app delivery. FR-067, FR-068, FR-069, and FR-071 stay Proposed. FR-070 and FR-072 claim presence only.

## Ideals sources

- Module plans: `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/notifications/prd.md`, `project-plan.md`, `implementation-plan.md`, `test-strategy.md` (Verified in the freeze manifest).
- Functional requirements: `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/functional/FR-067.md` through `FR-072.md`.
- Stories: `ideals/ReSys.AnyLock/bmad-output/stories/12.1.email-notifications.story.md` (12.1 Email Notifications via SendGrid), `12.2.sms-notifications.story.md` (12.2 SMS Notifications via Twilio), `12.3.push-notifications.story.md` (12.3 Push Notifications), `12.4.webhook-notifications.story.md` (12.4 Webhook Notifications), `12.5.in-app-notifications.story.md` (12.5 In-App Notifications via SignalR), `12.6.template-management.story.md` (12.6 Notification Template Management). Each story file states Status: backlog.
- Epic: `ideals/ReSys.AnyLock/bmad-output/epics.md`, Epic 12 Notifications and Messaging.
- Use cases: UC-12.1 through UC-12.6 in `ideals/ReSys.AnyLock/projects/ReSys.AnyLockv2/docs/01-requirements/use-cases/`.
- FR statements, priorities, and acceptance criteria come from `.superpowers/sdd/2026-12-15-multi-role-documentation-framework/fr-statements.md`, Notification Engine section.

## Contradictions and open questions

- Webhook ownership split: FR-070 assigns webhook notifications to this module (story 12.4). FR-079 assigns webhook management to the integrations module. SSSS holds one `WebhookController` per rental tree. Question: does this module send webhooks, or does the integrations module own registration, signing, and retry? Status: Open. Record the decision in both module files when the owner settles it.
- Channel scope split: the PRD solution lists Email (SendGrid), SMS (Twilio), Push (FCM/APNs), WhatsApp Business, Slack, and In-App. FR-067 through FR-071 cover email, SMS, push, webhook, and in-app only. No FR covers WhatsApp or Slack. Question: do later FRs add those channels? Status: Unknown.
- Mobile scope split: FR-069 requires iOS and Android push. The v2 charter line recorded in the readiness review keeps native mobile a v1 non-goal, while the architecture plan draws a future mobile app with push (see C-07). Question: which release ships push delivery? Status: Contradictory.
- Cross-module story trace: FR-002 (white-label branding) also traces to story 12.1. Question: do branded templates belong to tenants or to this module? Status: Open.
- Implementation existence: ideals sources state that no verified implementation exists in the v2 set, while SSSS trees hold notification code (see C-01). This file claims presence only for FR-070 and FR-072. Status: Contradictory until the owner declares a baseline.

## Test hooks

| Hook | FR | Test issues from module test strategy | Level | Source |
|---|---|---|---|---|
| TH-FR-067 | FR-067 | #T1210 email service (SendGrid) integration tests | Integration | `ideals/ReSys.AnyLock/docs/ways-of-work/plan/locksys-platform/notifications/test-strategy.md` |
| TH-FR-068 | FR-068 | #T1211 SMS service (Twilio) integration tests | Integration | Same test strategy |
| TH-FR-069 | FR-069 | #T1220 multi-channel delivery E2E test | E2E | Same test strategy |
| TH-FR-070 | FR-070 | #T1202 queue processing unit tests; #T1220 multi-channel delivery E2E test | Unit, E2E | Same test strategy |
| TH-FR-071 | FR-071 | #T1220 multi-channel delivery E2E test | E2E | Same test strategy |
| TH-FR-072 | FR-072 | #T1200 template rendering unit tests; #T1201 variable resolution unit tests; #T1221 template management E2E test | Unit, E2E | Same test strategy |
