"""Ordered page builders for the LockSys design pack.

Each module owns one page or frame and exposes `build()` returning a JSX
string. File names mirror the taphoa-pos-dev3 page_*.js split.
"""

PAGE_MODULES = [
    ("00-cover", "p00_cover"),
    ("01-design-system", "p01_design_system"),
    ("02-web-dashboard", "p02_web_dashboard"),
    ("03-web-lockers-assignment", "p03_web_lockers_assignment"),
    ("04-operator-deposit", "p04_operator_deposit"),
    ("05-operator-offline-sync", "p05_operator_offline_sync"),
    ("06-recipient-pickup", "p06_recipient_pickup"),
    ("07-kiosk-self-service", "p07_kiosk_self_service"),
    ("08-rental-pricing", "p08_rental_pricing"),
    ("09-evidence-chain", "p09_evidence_chain"),
    ("10-system-design", "p10_system_design"),
    ("11-journeys", "p11_journeys"),
    ("12-tenants-onboarding", "p12_tenants_onboarding"),
    ("13-facilities-devices", "p13_facilities_devices"),
    ("14-credentials-revocation", "p14_credentials_revocation"),
    ("15-billing-invoices", "p15_billing_invoices"),
    ("16-maintenance-workorders", "p16_maintenance_workorders"),
    ("17-identity-users", "p17_identity_users"),
    ("18-integrations-webhooks", "p18_integrations_webhooks"),
    ("19-notifications", "p19_notifications"),
    ("20-deposit-jammed", "p20_deposit_jammed"),
    ("21-pickup-door-failed", "p21_pickup_door_failed"),
    ("22-kiosk-pin-lockout", "p22_kiosk_pin_lockout"),
    ("23-state-gallery-web", "p23_state_gallery_web"),
    ("24-office-signin-mfa", "p24_office_signin_mfa"),
    ("25-kiosk-attract-access", "p25_kiosk_attract_access"),
    ("26-kiosk-credential-methods", "p26_kiosk_credential_methods"),
    ("27-kiosk-parcel-flows", "p27_kiosk_parcel_flows"),
    ("28-kiosk-asset-flows", "p28_kiosk_asset_flows"),
    ("29-kiosk-evidence-keys", "p29_kiosk_evidence_keys"),
    ("30-kiosk-attendant-recovery", "p30_kiosk_attendant_recovery"),
    ("31-office-parcels-assets-keys", "p31_office_parcels_assets_keys"),
    ("32-office-tenant-config", "p32_office_tenant_config"),
    ("33-office-notifications-pricing", "p33_office_notifications_pricing"),
    ("34-office-rental-revenue", "p34_office_rental_revenue"),
    ("35-office-reports-admin", "p35_office_reports_admin"),
]

DECKS = {
    "business-deck": ["00-cover", "10-system-design", "11-journeys", "08-rental-pricing", "09-evidence-chain"],
    "design-deck": ["01-design-system", "02-web-dashboard", "07-kiosk-self-service", "25-kiosk-attract-access"],
    "engineering-deck": ["10-system-design", "03-web-lockers-assignment", "05-operator-offline-sync", "31-office-parcels-assets-keys"],
}
