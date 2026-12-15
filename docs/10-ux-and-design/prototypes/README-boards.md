---
id: UX-PROTO
title: LockSys Prototype Boards and Developer Handoff (UX-PROTO)
status: draft
owner: A8-frontend-accessibility-architect
reviewers:
  - A18-documentation-engineer
  - A0-documentation-architect
source_baseline:
  repository_commit: "fa73ce1d76f67667f62b4e887778d5d1ac8c3d6a"
  constitution: "LockSys project charter at docs/05-projects/locksys/00-governance/project-charter.md"
  decision_log: "docs/05-projects/locksys/00-governance/decision-log.md"
evidence_status: proposed
standards:
  - ISO 9241-210:2019
  - WCAG 2.2
created: "2026-12-15"
last_reviewed: "2026-12-15"
---

# LockSys Prototype Boards and Developer Handoff (UX-PROTO)

Owner: A8-frontend-accessibility-architect. Reviewers: A18-documentation-engineer and A0-documentation-architect. Status: draft. Evidence status: Proposed for design intent. Writers mark the exported artifacts Verified by inspection. The A8 architect viewed each exported PNG in this set and recorded the verdict per frame in the Phase 05 mockups report. Writers claim zero product implementation from this document. The tracked repository holds zero product implementation evidence. Frame artwork proves artwork; frame artwork proves no built interface.

Writers build the four frames with the builder at [build_phase05_mockups.py](../mockups/build_phase05_mockups.py). Developers open the native sources at [scr-ops-dep-003-operator-deposit.fig](../mockups/source/scr-ops-dep-003-operator-deposit.fig), [scr-rec-pick-002-recipient-pickup.fig](../mockups/source/scr-rec-pick-002-recipient-pickup.fig), [scr-off-exc-001-office-exceptions.fig](../mockups/source/scr-off-exc-001-office-exceptions.fig), and [scr-ops-off-001-operator-offline.fig](../mockups/source/scr-ops-off-001-operator-offline.fig). Developers read token values in [design-tokens.md](../../05-projects/locksys/04-design/design-tokens.md). Writers use seed colour #1E40AF as a stand-in for the Material 3 primary role and for the Fluent 2 brand background. Generated theme files carry no values yet. Writers mark each generated theme value in the frames as an Assumption.

## 1. Frame inventory

| Frame | Surface system | Size | Native source | PNG export | PDF export |
|---|---|---|---|---|---|
| SCR-OPS-DEP-003 operator deposit confirmation | Material 3 | 390 x 844 | [fig](../mockups/source/scr-ops-dep-003-operator-deposit.fig) | [png](../../17-visual-delivery/png/scr-ops-dep-003-operator-deposit.png) | [pdf](../../17-visual-delivery/pdf/scr-ops-dep-003-operator-deposit.pdf) |
| SCR-REC-PICK-002 recipient pickup, credential expired | Material 3 | 390 x 844 | [fig](../mockups/source/scr-rec-pick-002-recipient-pickup.fig) | [png](../../17-visual-delivery/png/scr-rec-pick-002-recipient-pickup.png) | [pdf](../../17-visual-delivery/pdf/scr-rec-pick-002-recipient-pickup.pdf) |
| SCR-OFF-EXC-001 office exception queue | Fluent 2 | 1440 x 900 | [fig](../mockups/source/scr-off-exc-001-office-exceptions.fig) | [png](../../17-visual-delivery/png/scr-off-exc-001-office-exceptions.png) | [pdf](../../17-visual-delivery/pdf/scr-off-exc-001-office-exceptions.pdf) |
| SCR-OPS-OFF-001 operator offline queue | Material 3 | 390 x 844 | [fig](../mockups/source/scr-ops-off-001-operator-offline.fig) | [png](../../17-visual-delivery/png/scr-ops-off-001-operator-offline.png) | [pdf](../../17-visual-delivery/pdf/scr-ops-off-001-operator-offline.pdf) |

Writers merge the four frame PDFs into [phase05-mockups.pdf](../../17-visual-delivery/pdf/phase05-mockups.pdf) (4 pages).

## 2. Clickable prototyping limit

Writers ran `openpencil --version` and recorded version 0.18.0. Writers ran `openpencil tool list` and read 120 available tools. The tool list holds no prototype navigation tool and no frame-link tool. A search of the tool list for prototype, interaction, link, and navigate returns zero matching tools. The list holds slide animation tools and component behaviour tools, and those tools serve slides and components, and not frame-to-frame navigation. Writers state the limit here: the CLI build in this repo produces static frames, and static frames carry no clickable path. Developers implement the step order in Section 3 in product code. Writers record each link between frames as a board row, and product code owns the click behaviour, the focus move, and the back path for each row.

## 3. Clickable-path board

Writers order steps inside each journey and name the next frame for each step. A frame exit hands the user to the next frame in the same journey, or to the named support or office path, and the table names the condition for each exit.

| Journey | Step order | Entry condition | Exit action | Next frame or path | Wording rule for the step |
|---|---|---|---|---|---|
| Deposit | 1. SCR-OPS-DEP-003, stepper at step 4 | Operator credential passes, controller accepts CMD-8841 for locker L-08 | Door-closed report and occupied report match L-08 | Step 5 state on the same frame: Deposit confirmed | Steps 1 to 3 read DONE. Step 4 reads NOW. Step 5 reads WAITING. The screen confirms a deposit at step 5 and at no earlier step. |
| Deposit, jammed door | 2. Jammed-door panel on SCR-OPS-DEP-003 | Sensors report door open after 30 seconds | Operator contacts support with CMD-8841 and locker L-08 | Support path, then SCR-OFF-EXC-001 row "Door open, CMD-8841" | Text reads: Door did not close. Deposit stays unconfirmed. The operator marks no deposit complete in this branch. |
| Deposit, connection loss | 3. SCR-OPS-OFF-001 | Device loses network during deposit or pickup work | Reconnect sends queued actions in queue order | Return to the active journey frame after server acknowledgement | Every unsent action reads QUEUED. The screen grants no success text before acknowledgement. |
| Pickup, expired credential | 1. SCR-REC-PICK-002 | Recipient credential expires at 08:00 before pickup | Recipient calls support or requests a new credential | Support path, then a fresh credential at locker L-08 | The frame shows no Open locker button. Text states: Locker L-08 stays closed. |
| Pickup, completion | 2. Fresh credential at L-08 (completion state sits outside this frame set) | Recipient opens L-08 with the fresh credential, takes parcel P-221, and closes the door | Locker reports door closed and compartment empty | Pickup complete state in the recipient app | The app marks pickup complete after the door-closed report and the empty-compartment report. Credential acceptance grants no completion text. |
| Office exceptions | 1. SCR-OFF-EXC-001 | Tenant administrator opens the exception queue for one tenant | Administrator sets the tenant selector, filters by severity, and picks a row action | Exception detail for the picked row (detail screen sits outside this frame set) | Severity text travels with colour. State text names the record state. Row actions carry text labels. |

Writers flag two gaps for the coordinator. The pickup completion state carries no frame in this set, and the exception detail screen carries no frame in this set. Developers build each gap screen from the wording rules in Section 5, and the A8 architect reviews each gap screen before the screen enters a release candidate.

## 4. Developer handoff per screen

### SCR-OPS-DEP-003 operator deposit confirmation

- Developers draw the target compartment as the first card: compartment L-08, Zone C, Bank C-1, Central Campus, parcel P-221, recipient C-118. The card states: Deposit opens L-08 and no other compartment.
- Developers render a five-step stepper: credential accepted, command submitted, acknowledged, door observed, deposit confirmed. State words read DONE, DONE, DONE, NOW, and WAITING in the frame state. Step 4 detail reads: Waiting for a door sensor report.
- State rules: credential acceptance starts the flow and confirms no door movement. Command submission records the send. Controller acknowledgement starts the door timer. Sensor reports advance steps 4 and 5. Developers gate step 5 on a door-closed report and an occupied report for L-08.
- Error variant: after 30 seconds with the door open, the screen shows the jammed-door panel. Panel text reads: Door did not close. Deposit stays unconfirmed. Keep clear. Contact support with CMD-8841. Do not mark complete.
- Actions: the primary button reads Waiting for door report and takes no deposit action. The secondary button opens the support path. Developers keep both buttons at a minimum height of 44px on the touch surface.
- Token references: primary #1E40AF, primary container #DBEAFE as a generated-theme Assumption, error container #FEE2E2, Neutral 200 #E5E7EB stroke, radius 16px on cards, spacing 16px screen padding, spacing 10px to 12px between blocks.

### SCR-REC-PICK-002 recipient pickup, credential expired

- Developers open the frame in the expired state. The error banner reads: Credential expired. Locker L-08 stays closed. The banner states no door opened.
- Developers render the detail rows: parcel P-221, locker L-08 Zone C Central Campus, credential expired 08:00 today, parcel state still in L-08 with pickup incomplete.
- Support path: step 1 calls support on 0800 555 0142 from 07:00 to 22:00 with option 2 for pickup help. Step 2 quotes parcel P-221 and locker L-08. Step 3 uses the new credential at L-08 and shares no code. Support sends no code by voice call.
- Completion rule: pickup completes after L-08 reports door closed and compartment empty. Credential acceptance alone completes no pickup. Developers show no Open locker button in the expired state. The primary action opens the support path, and the secondary action requests a new credential.
- Token references: error container #FEE2E2 with Error #DC2626 heading text, primary #1E40AF for numbered steps and the primary button, primary container #DBEAFE as a generated-theme Assumption for the completion rule card, radius 9999px on pill buttons.

### SCR-OFF-EXC-001 office exception queue

- Developers build a dense table: severity, exception, locker, age, state, owner, action. Ten rows render in the frame, and the pager reads Rows 1 to 10 of 42 exceptions. Severity chips carry text labels: CRITICAL, HIGH, MEDIUM, LOW. State chips carry OPEN, ACKNOWLEDGED, and SCHEDULED in the frame rows.
- Tenant selector: developers bind the selector to one tenant, Acme Corp (acme) in the frame. The selector carries the keyboard focus outline in the frame: a 3px stroke in Primary Dark #1E3A8A. The token file records a 2px focus border in Primary Light #3B82F6 for components (Section 6 of the token file). Developers implement a focus outline at 2px or wider in a focus colour with contrast at 3:1 or better against the surface, and developers keep the outline visible in each state. Writers mark the exact generated focus value as an Assumption until the Fluent theme file states the value.
- Severity filters: developers render All severities, Critical 3, High 9, Medium 18, and Low 12 as selectable pills with text labels and counts. The selected pill carries the brand fill and white text. Selection state travels with text and fill, and colour carries no meaning alone.
- Focus order: the focus note on the frame states the tab order: tenant selector, severity filters, then the first row action. Developers manage focus within the table region and return focus to the trigger after each dialog, per the modal rule in the token file.
- Row actions: the focused first row carries a filled Review exception button. Each other row carries a text Review action. Developers keep text labels on each row action and keep targets at 24px minimum height on this desktop surface, with 32px or 40px at the button sizes in the token file.
- Token references: Fluent brand background #1E40AF as a stand-in, neutral stroke #D1D1D1 in the frame (generated-theme Assumption; the token file states Neutral 200 #E5E7EB), page background #F5F5F5 as a generated-theme Assumption, radius 4px on table and buttons, spacing 8px to 16px inside the table.

### SCR-OPS-OFF-001 operator offline queue

- Developers render the offline banner first: Offline. No network connection. Banner text states the server received nothing yet and grants no success claim for queued actions.
- Reconnecting state: a card reads Reconnecting with a RETRYING chip, the last attempt time 09:41:12, and the queue send rule: the queue sends in order after reconnect. Developers drive the retry timer in product code; the frame shows the waiting state and each timestamp.
- Queue list: three queued actions render with a QUEUED chip on each row: deposit confirmation for L-08 at 09:38, a door-closed report for L-08 at 09:40, and a pickup start for L-08 at 09:41. Each row states Not sent and names the missing acknowledgement. Developers set the deposit row and the pickup row to incomplete states until sensor evidence and server acknowledgement arrive.
- Storage card: device queue storage reads OK with 3 actions held, and send order reads oldest first. Developers surface storage faults in place of the OK value.
- Actions: the button reads Waiting for connection in a disabled tonal style and takes no send action. Footer text bars success wording until server acknowledgement: Tell no recipient that a deposit succeeded until the server acknowledgement arrives.
- Token references: warning container #FEF3C7 with Warning #D97706 chip text, primary #1E40AF for the reconnecting heading, radius 16px on cards, 44px minimum touch target at implementation.

## 5. Wording rules for developers

Writers state each rule as a screen text requirement. Developers copy the state words from the frames into product strings and keep the negation in each rule.

| Event | Screen text | Barred text |
|---|---|---|
| Credential passes | Credential accepted | Door open |
| Controller accepts a command | Acknowledged, with the command ID and time | Deposit confirmed |
| Sensors report a jammed door | Door did not close. Deposit stays unconfirmed. | Deposit complete |
| Sensors match a deposit | Deposit confirmed after door-closed and occupied reports for the target compartment | Confirmed on acknowledgement |
| Credential expires before pickup | Credential expired. Locker stays closed. | Open locker |
| Sensors match a pickup | Pickup complete after door-closed and empty-compartment reports | Complete on credential acceptance |
| Device works offline | Queued on device, with Not sent under each action | Sent, Success, and Done for unsent actions |
| Server acknowledges queued work | Sent in queue order, with the acknowledgement time | Success at queue time |

Each rule keeps a named actor in product copy and in error copy: the controller reports, the server acknowledges, support issues a fresh credential, and the operator contacts support. Developers add no celebratory success text to acknowledgement states.

## 6. Accessibility notes for developers

- Developers keep body text at 4.5:1 contrast or better and large text and focus indicators at 3:1 or better, per the contrast pairs in the token file (Section 7). Writers claim no measured compliance from the frames. The A8 architect records contrast checks from rendered product screens at implementation review.
- Developers pair each status colour with a text label. Chips in each frame carry words: DONE, NOW, WAITING, QUEUED, RETRYING, severity names, and state names.
- Developers keep focus visible on the office surface, keep the focus order in Section 4 on SCR-OFF-EXC-001, and return focus to the trigger after dialogs. Developers trap focus inside dialogs and close dialogs on Escape, per the token file modal rule.
- Developers size touch targets on mobile frames at 44px minimum width and height, per the token file button rule. Desktop row actions meet 24px minimum height, and button heights follow 32px, 40px, and 48px at implementation.
- Developers honour reduced motion for the reconnecting state. The frame shows a static RETRYING chip. Product code adds a spinner at a 1s linear rotation from the token file, and product code pauses the animation under reduced motion.

## 7. Verification record for the artifacts

Writers ran the builder at [build_phase05_mockups.py](../mockups/build_phase05_mockups.py) with `/tmp/opencode/pdfvenv/bin/python docs/10-ux-and-design/mockups/build_phase05_mockups.py`. The builder copies the seed .fig, clears the seed page with `openpencil eval`, renders JSX with `openpencil tool call render`, exports each frame node to PNG and PDF with `openpencil export`, and merges the four PDFs with pypdf. Writers then ran `openpencil tool call get_page_tree` on each .fig file with depth 1 and read one root frame per file at the exact size in Section 1. Writers viewed each exported PNG and recorded a pass verdict for each frame after fix rounds. The Phase 05 mockups report for this build carries the command list, the first-round defects, and the per-frame verdicts in session evidence.

## Change log

| Version | Date | Author role | Change | Approver |
|---|---|---|---|---|
| 0.1 | 2026-12-15 | A8-frontend-accessibility-architect | Initial issue with four frames, clickable-path board, and handoff notes | None |
