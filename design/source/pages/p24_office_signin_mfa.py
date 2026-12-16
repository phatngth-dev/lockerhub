"""LockSys design page builder: p24_office_signin_mfa."""
from helpers import *  # noqa: F401,F403
from kit import *  # noqa: F401,F403

def build():
    form = panel("Sign in",
                 kv("Email", "admin@acme.example")
                 + kv("Password", "Hidden value")
                 + kv("Tenant scope", "Acme Corp after sign in")
                 + F(F(T("Sign in", 14, 700, "#FFFFFF", align="center"), bg=PRI, rounded=9999, px=18, py=11, justify="center")
                     + F(T("Use SSO", 14, 700, PRI, align="center"), bg=M3_PRIMARY_CONTAINER, rounded=9999, px=18, py=11, justify="center"),
                     flex="row", gap=10, w="fill")
                 + rules("MOD-13", "FR-074", "SEC-002 expiry"))
    mfa = panel("MFA challenge and enrolment",
                kv("Method", "TOTP selected")
                + kv("Backup codes", "Shown once at enrolment")
                + kv("Trusted device", "This browser, recorded")
                + T("Session expiry opens sign in again. Zero queued mutation submits automatically.", 12, 400, BODY, w="fill")
                + rules("FR-077", "Step up for elevated scopes"))
    deny = F(T("Expired session", 14, 700, ERR, w="fill")
             + T("Sign in again returns to the same facet. Entered office values stay held for review.", 12, 400, BODY, w="fill"),
             flex="col", gap=3, p=14, bg=ERR_BG, rounded=16, w="fill")
    top = F(T("Office sign-in", 28, 700, INK, w="fill")
            + T("WEB sign-in · Material 3 adaptive · MOD-13 identity", 13, 400, MUT, w="fill"),
            flex="col", gap=3, w="fill")
    cols = F(form + mfa, flex="row", gap=16, items="start", w="fill")
    return F(top + cols + deny, name="24 Office sign-in and MFA", w=1440, h=900, bg=PAGE_BG, flex="col", gap=14, p=24)
