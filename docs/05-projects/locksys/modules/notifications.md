# Notifications module

Epic and requirements anchor: Epic 12, FR-067, FR-068, FR-069, FR-070, FR-071, FR-072, stories 12.1 to 12.6.

> Provenance: Writers pinned the design sources for this module in [source-freeze-manifest.md](../10-maintenance/source-freeze-manifest.md). Open that manifest for lineage dates and controller lists.

## Purpose

Event trigger starts a send run: the engine renders a managed template, sends through the channel, and tracks delivery. Email sends inside 30 seconds in HTML and text versions, honours unsubscribe, and tracks delivery (FR-067). SMS sends inside 60 seconds, confirms delivery, honours opt-out, and tracks cost (FR-068). Push sends to iOS and Android inside 10 seconds, updates badges, and tracks delivery (FR-069). Webhooks sign payloads, retry with backoff, and keep delivery history (FR-070). In-app delivery pushes in real time, tracks read and unread state, offers a notification centre, and honours user preferences (FR-071). Templates support CRUD, variable interpolation, preview, and version history (FR-072).


## Actors

| Actor | Role in this module |
|---|---|
| Customer / Member | Receives parcel and account notices, sets preferences and opt-outs |
| Tenant Admin | Owns tenant templates and channel settings |
| Staff Operator | Triggers operational notices and checks delivery |
| Platform Admin | Oversees providers, queues, and template governance |

## Responsibilities

- Email delivery with HTML and text, unsubscribe handling, delivery tracking
- SMS delivery with delivery confirmation, opt-out handling, cost tracking
- Push delivery to iOS and Android with badge updates and delivery tracking
- Webhook delivery with payload signing, backoff retry, delivery history
- In-app delivery with real-time push, read state, notification centre, preferences
- Template management: CRUD, variable interpolation, preview, version history

## Requirements

| ID | Requirement | Priority | Story | Status |
|---|---|---|---|---|
| FR-067 | System must send email notifications | Must | 12.1 | Proposed |
| FR-068 | System must send SMS notifications | Must | 12.2 | Proposed |
| FR-069 | System must send push notifications | Should | 12.3 | Proposed |
| FR-070 | System must send webhook notifications | Must | 12.4 | Proposed |
| FR-071 | System must send in-app notifications | Must | 12.5 | Proposed |
| FR-072 | System must manage notification templates | Should | 12.1, 12.6 | Proposed |

## Use cases

| ID | Title |
|---|---|
| UC-12.1 | Email Notifications via SendGrid |
| UC-12.2 | SMS Notifications via Twilio |
| UC-12.3 | Push Notifications |
| UC-12.4 | Webhook Notifications |
| UC-12.5 | In-App Notifications via SignalR |
| UC-12.6 | Notification Template Management |

## Key flows

1. Event fires an email notice. You render the template, send HTML and text versions inside 30 seconds, honour unsubscribe lists, and record delivery (FR-067, story 12.1).
2. Event fires an SMS notice. You send inside 60 seconds, record delivery confirmation and cost, and honour opt-out requests (FR-068, story 12.2).
3. Event fires a push notice. You deliver to iOS and Android inside 10 seconds, update badges, and track delivery state (FR-069, story 12.3).
4. Event fires a webhook. You sign the payload, deliver inside 30 seconds, retry failures with backoff, and keep history (FR-070, story 12.4).
5. Event fires an in-app notice. You push in real time, mark read and unread state, show the notice centre, and apply user preferences (FR-071, story 12.5).
6. Tenant Admin edits a template. You support CRUD, interpolate variables, offer preview, and keep version history (FR-072, stories 12.1 and 12.6).

## Data

- Template record: name, key, subject, audience groups and users, body, version
- Send queue record: channel, recipient, template, state, retry count
- Delivery log per channel: sent time, confirmation, failure reason
- SMS cost record and email delivery record
- User preference record: channel opt-ins, unsubscribe state
- Webhook delivery record: endpoint, signature, attempts, history

## Interfaces

- Target LockSys operations: send email, send SMS, send push, send webhook, deliver in-app, manage templates.
- Old code, relacsys surface: `api/notification-template` accepts template create, read, update, delete, and a send action on template id for test sends.
- `api/send-method` accepts send method CRUD. Send methods name delivery channels in old code.
- Old-code helpers cover email sending, SMS sending, Telegram bot sending, template data assembly, and notification handling. NotificationLog and SmsLog entities record sends. NotificationWaitSend records queued sends.
- Target providers in the FR set: SendGrid for email (FR-067 test hooks), Twilio for SMS (FR-068). Old-code send services prove channel sending exists. Delivery timing, opt-out handling, and template versioning under FR-067 to FR-072 stay target behaviours.

## Acceptance criteria

### FR-067 Send email notifications (story 12.1)

- Send email within 30 seconds of the trigger event.
- Send HTML and text versions of each email.
- Honour unsubscribe requests.
- Track email delivery.

### FR-068 Send SMS notifications (story 12.2)

- Send SMS within 60 seconds of the trigger event.
- Confirm SMS delivery.
- Honour SMS opt-out requests.
- Track SMS cost.

### FR-069 Send push notifications (story 12.3)

- Send push notifications within 10 seconds.
- Support iOS and Android platforms.
- Update notification badges.
- Track push delivery.

### FR-070 Send webhook notifications (story 12.4)

- Send webhook notifications within 30 seconds.
- Sign webhook payloads.
- Retry failed deliveries with backoff.
- Keep webhook delivery history.

### FR-071 Send in-app notifications (story 12.5)

- Deliver in-app notifications in real time.
- Track read and unread status.
- Provide a notification centre.
- Let users manage notification preferences.

### FR-072 Manage notification templates (stories 12.1, 12.6)

- Support template CRUD.
- Interpolate template variables.
- Offer template preview.
- Keep template version history.

## Old-code behaviour

NotificationTemplate records carry name, key, subject, audience groups and users for to, cc, and bcc, default message, and HTML body fields. Template routes manage records and fire test sends.
Send services handle email, SMS, and Telegram delivery. Notification handling services assemble template data and queue sends.
Hub lineage, snapshot 2025-06-15, net8.0, holds template CRUD, send-method CRUD, and send helpers. Lockerrental lineage, snapshot 2024-06-29, net6.0, holds a notification controller in the relacsys portal set.
Push delivery, webhook signing with history, in-app centre with read state, preference gating, and template version history in FR-069 to FR-072 have no controller counterpart in hub lineage. Template and send routes prove template management and channel sends exist.

## Evidence appendix

| Lineage | Controllers and services named | Status |
|---|---|---|
| locker-hub lineage, snapshot 2025-06-15 | NotificationTemplete controller, SendMethod controller, email and SMS send helpers, NotificationTemplate entity | Implemented for template routes and send helpers. Push, webhook, in-app rules unproven |
| lockerrental lineage, snapshot 2024-06-29 | Notification controller in relacsys portal set | Implemented for routes, historical snapshot |

## Open decisions

- **Webhook ownership.** FR-070 assigns webhook notifications here (story 12.4). FR-079 assigns webhook management to integrations. Owner decision pending: notifications emit events, integrations own registration, signing, and retry. Record the decision in both module files.
- **Channel scope.** The module plan lists WhatsApp Business and Slack channels. FR-067 to FR-071 cover email, SMS, push, webhook, and in-app. Owner decision pending: add WhatsApp and Slack requirements or defer the channels.
- **Mobile scope.** FR-069 requires iOS and Android push. v1 charter material keeps native mobile out of scope, and the architecture plan draws a future mobile app with push. Owner decision pending: name the release for push delivery.
- **Branding trace.** FR-002 (white-label branding, tenants module) also traces to story 12.1. Owner decision pending: tenants own brand assets, notifications own branded template rendering.

## Test hooks

| Test hook | Requirement | Verification idea |
|---|---|---|
| TH-FR-067 | FR-067 | #T1210 email service (SendGrid) integration tests. |
| TH-FR-068 | FR-068 | #T1211 SMS service (Twilio) integration tests. |
| TH-FR-069 | FR-069 | #T1220 multi-channel delivery E2E test. |
| TH-FR-070 | FR-070 | #T1202 queue processing unit tests; #T1220 multi-channel delivery E2E test. |
| TH-FR-071 | FR-071 | #T1220 multi-channel delivery E2E test. |
| TH-FR-072 | FR-072 | #T1200 template rendering unit tests; #T1201 variable resolution unit tests; #T1221 template management E2E test. |
