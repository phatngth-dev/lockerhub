#!/usr/bin/env python3
"""Generate partner-api.yaml for the LockSys Partner API (Proposed).

No live LockSys API exists and no running service exposes a real OpenAPI
document. This generator builds a Proposed contract from a Python dict and
writes JSON text into partner-api.yaml. JSON is valid YAML: a JSON text
parses as YAML 1.2, and every YAML parser and OpenAPI tool that reads YAML
reads this file. Readers run json.load on the file and get the same dict.

Run: python3 docs/08-interfaces/openapi/generate_spec.py
Output: partner-api.yaml next to this script. Drift rule: staff edit this
generator and rerun it. Staff never hand-edit partner-api.yaml.
"""

import json
from pathlib import Path

SPEC_PATH = Path(__file__).resolve().parent / "partner-api.yaml"

PROPOSED = "Proposed. No live LockSys API implements this operation."

RATE_LIMIT_HEADERS = {
    "X-RateLimit-Limit": {
        "description": "Proposed request allowance for the client class. Numeric value Unknown.",
        "schema": {"type": "integer"},
    },
    "X-RateLimit-Remaining": {
        "description": "Proposed remaining allowance in the current window.",
        "schema": {"type": "integer"},
    },
    "X-RateLimit-Reset": {
        "description": "Proposed window reset time in UTC ISO 8601 form.",
        "schema": {"type": "string", "format": "date-time"},
    },
}


def problem(description):
    return {
        "description": description,
        "content": {
            "application/problem+json": {
                "schema": {"$ref": "#/components/schemas/Problem"}
            }
        },
    }


def errors(codes):
    descriptions = {
        "400": "Validation failed. The problem carries errorCode validation_failed.",
        "401": "Authentication failed or the token lacks a valid signature or expiry.",
        "403": "The token lacks the required scope or role, or the tenant claim mismatches the request scope.",
        "404": "The named resource does not exist in the caller tenant scope. A foreign tenant identifier returns the same problem.",
        "409": "Conflict. Applies to an idempotency key reused with a different body and to a state conflict on the named resource.",
        "429": "Rate limit exceeded. The client honours the Retry-After header value.",
    }
    out = {}
    for code in codes:
        entry = problem(descriptions[code])
        if code == "429":
            entry["headers"] = {
                "Retry-After": {
                    "description": "Seconds until the client may retry. Proposed.",
                    "schema": {"type": "integer"},
                }
            }
        out[code] = entry
    return out


def list_response(item_schema):
    return {
        "description": "Success. The platform returns a data array and a paging envelope.",
        "headers": RATE_LIMIT_HEADERS,
        "content": {
            "application/json": {
                "schema": {
                    "type": "object",
                    "required": ["data", "paging"],
                    "properties": {
                        "data": {"type": "array", "items": item_schema},
                        "paging": {"$ref": "#/components/schemas/PageInfo"},
                    },
                }
            }
        },
    }


def item_response(schema_ref, description):
    return {
        "description": description,
        "headers": RATE_LIMIT_HEADERS,
        "content": {"application/json": {"schema": {"$ref": schema_ref}}},
    }


def cursor_params(extra=None):
    params = [
        {"$ref": "#/components/parameters/Cursor"},
        {"$ref": "#/components/parameters/Limit"},
        {"$ref": "#/components/parameters/Sort"},
    ]
    if extra:
        params.extend(extra)
    return params


def query_param(name, description, schema_type="string"):
    return {
        "name": name,
        "in": "query",
        "required": False,
        "description": description,
        "schema": {"type": schema_type},
    }


def path_id(description):
    return {
        "name": "id",
        "in": "path",
        "required": True,
        "description": description,
        "schema": {"type": "string"},
    }


READ_SECURITY = [{"oauth2ClientCredentials": ["integrator.read"]}]
WRITE_SECURITY = [{"oauth2ClientCredentials": ["integrator.write"]}]

SPEC = {
    "openapi": "3.1.0",
    "info": {
        "title": "LockSys Partner API",
        "version": "1.0.0-proposed",
        "description": (
            "PROPOSED - NOT IMPLEMENTED. "
            "No live LockSys API exists at the baseline commit for this document. "
            "Readers treat each operation, schema, scope name, and status value in this "
            "file as a proposal for build and contract test planning. "
            "The file claims zero implementation evidence and zero test evidence. "
            "Conventions: OpenAPI 3.1, RFC 9457 problem details with content type "
            "application/problem+json, cursor pagination, an Idempotency-Key header on "
            "each mutating operation, and tenant in path /tenants/{tenantId}/... compared with the token claim (GL-14, IFR-003). "
            "The server base supplies the /api/v1 prefix. "
            "Field names follow the data dictionary (DATA-DICT) in LockSys terms."
        ),
        "x-contract-status": "proposed-not-implemented",
    },
    "servers": [
        {
            "url": "https://api.example.invalid/api/v1",
            "description": "Placeholder host with the /api/v1 prefix (GL-03, IFR-001). Proposed. No live server exists at this address.",
        }
    ],
    "tags": [
        {"name": "Tenants", "description": "Platform tenant administration. Proposed."},
        {"name": "Facilities", "description": "Facility reads. Proposed."},
        {"name": "Lockers", "description": "Locker reads. Proposed."},
        {"name": "Assignments", "description": "Assignment create and release. Proposed."},
        {"name": "Credentials", "description": "Credential reads and revocation. Proposed."},
        {"name": "Audit", "description": "Audit event reads. Proposed."},
        {"name": "Devices", "description": "Device enrolment. Proposed."},
        {"name": "System", "description": "Health. Proposed."},
    ],
    "security": [{"oauth2ClientCredentials": ["integrator.read"]}],
    "paths": {
        "/tenants": {
            "get": {
                "tags": ["Tenants"],
                "summary": "List tenants (platform scope)",
                "description": (
                    "List tenants under a platform scope. " + PROPOSED +
                    " Tenant-scoped calls carry the tenant in the path (GL-14); "
                    "this platform call names the managed tenant set."
                ),
                "operationId": "listTenants",
                "security": READ_SECURITY,
                "parameters": cursor_params([
                    query_param("status", "Filter by tenant status value. Enum values stay Proposed pending the tenant state model."),
                ]),
                "responses": {
                    "200": list_response({"$ref": "#/components/schemas/Tenant"}),
                    **errors(["400", "401", "403", "429"]),
                },
            },
            "post": {
                "tags": ["Tenants"],
                "summary": "Create a tenant (platform scope)",
                "description": (
                    "Create one tenant. " + PROPOSED +
                    " A platform scope is required. The platform writes an audit record for the mutation. "
                    "The client sends zero tenant identifier for the new tenant; the platform assigns the identifier."
                ),
                "operationId": "createTenant",
                "security": WRITE_SECURITY,
                "parameters": [{"$ref": "#/components/parameters/IdempotencyKey"}],
                "requestBody": {
                    "required": True,
                    "content": {
                        "application/json": {
                            "schema": {"$ref": "#/components/schemas/TenantCreateRequest"}
                        }
                    },
                },
                "responses": {
                    "201": item_response("#/components/schemas/Tenant", "Created. The platform returns the new tenant."),
                    **errors(["400", "401", "403", "409", "429"]),
                },
            },
        },
        "/tenants/{id}": {
            "get": {
                "tags": ["Tenants"],
                "summary": "Get one tenant by identifier (platform scope)",
                "description": (
                    "Return one tenant under a platform scope. " + PROPOSED +
                    " An unknown identifier returns the not_found problem."
                ),
                "operationId": "getTenant",
                "security": READ_SECURITY,
                "parameters": [path_id("Opaque tenant identifier. The client treats the value as opaque.")],
                "responses": {
                    "200": item_response("#/components/schemas/Tenant", "Success. The platform returns the tenant."),
                    **errors(["400", "401", "403", "404", "429"]),
                },
            }
        },
        "/tenants/{tenantId}/facilities": {
            "get": {
                "tags": ["Facilities"],
                "summary": "List facilities in the caller tenant",
                "description": (
                    "List facilities for the path tenant. " + PROPOSED +
                    " Path tenantId must match the token tenant claim (GL-14)."
                ),
                "operationId": "listFacilities",
                "security": READ_SECURITY,
                "parameters": cursor_params([
                    query_param("status", "Filter by facility status value. Enum values stay Proposed."),
                ]),
                "responses": {
                    "200": list_response({"$ref": "#/components/schemas/Facility"}),
                    **errors(["400", "401", "403", "429"]),
                },
            }
        },
        "/tenants/{tenantId}/lockers": {
            "get": {
                "tags": ["Lockers"],
                "summary": "List lockers in the caller tenant",
                "description": (
                    "List locker compartments for the path tenant. " + PROPOSED +
                    " Path tenantId must match the token tenant claim (GL-14)."
                ),
                "operationId": "listLockers",
                "security": READ_SECURITY,
                "parameters": cursor_params([
                    query_param("state", "Filter by locker state value. Enum values stay Proposed."),
                    query_param("deviceId", "Filter by the bound device identifier."),
                ]),
                "responses": {
                    "200": list_response({"$ref": "#/components/schemas/Locker"}),
                    **errors(["400", "401", "403", "429"]),
                },
            }
        },
        "/tenants/{tenantId}/lockers/{id}": {
            "get": {
                "tags": ["Lockers"],
                "summary": "Get one locker by identifier",
                "description": (
                    "Return one locker in the caller tenant scope. " + PROPOSED +
                    " An identifier from a foreign tenant returns the not_found problem."
                ),
                "operationId": "getLocker",
                "security": READ_SECURITY,
                "parameters": [path_id("Opaque locker identifier. The client treats the value as opaque.")],
                "responses": {
                    "200": item_response("#/components/schemas/Locker", "Success. The platform returns the locker."),
                    **errors(["400", "401", "403", "404", "429"]),
                },
            }
        },
        "/tenants/{tenantId}/assignments": {
            "post": {
                "tags": ["Assignments"],
                "summary": "Create an assignment",
                "description": (
                    "Create one assignment for a locker in the caller tenant. " + PROPOSED +
                    " The platform enforces one active assignment per locker and returns a conflict problem "
                    "for an occupied locker. The platform writes an audit record for the mutation."
                ),
                "operationId": "createAssignment",
                "security": WRITE_SECURITY,
                "parameters": [{"$ref": "#/components/parameters/IdempotencyKey"}],
                "requestBody": {
                    "required": True,
                    "content": {
                        "application/json": {
                            "schema": {"$ref": "#/components/schemas/AssignmentCreateRequest"}
                        }
                    },
                },
                "responses": {
                    "201": item_response("#/components/schemas/Assignment", "Created. The platform returns the new assignment."),
                    **errors(["400", "401", "403", "409", "429"]),
                },
            }
        },
        "/tenants/{tenantId}/assignments/{id}/release": {
            "post": {
                "tags": ["Assignments"],
                "summary": "Release an assignment",
                "description": (
                    "Release one active assignment in the caller tenant. " + PROPOSED +
                    " The platform writes an audit record for the mutation. "
                    "A second release for a closed assignment returns a conflict problem."
                ),
                "operationId": "releaseAssignment",
                "security": WRITE_SECURITY,
                "parameters": [
                    path_id("Opaque assignment identifier. The client treats the value as opaque."),
                    {"$ref": "#/components/parameters/IdempotencyKey"},
                ],
                "requestBody": {
                    "required": False,
                    "content": {
                        "application/json": {
                            "schema": {"$ref": "#/components/schemas/AssignmentReleaseRequest"}
                        }
                    },
                },
                "responses": {
                    "200": item_response("#/components/schemas/Assignment", "Success. The platform returns the released assignment."),
                    **errors(["400", "401", "403", "404", "409", "429"]),
                },
            }
        },
        "/tenants/{tenantId}/credentials": {
            "get": {
                "tags": ["Credentials"],
                "summary": "List credentials in the caller tenant",
                "description": (
                    "List credentials for the path tenant. " + PROPOSED +
                    " The platform returns zero credential material in each record: zero secret hashes, "
                    "zero raw PIN or QR payload values, and zero biometric template references."
                ),
                "operationId": "listCredentials",
                "security": READ_SECURITY,
                "parameters": cursor_params([
                    query_param("status", "Filter by credential status value. Enum values stay Proposed."),
                    query_param("credentialType", "Filter by credential type value."),
                ]),
                "responses": {
                    "200": list_response({"$ref": "#/components/schemas/Credential"}),
                    **errors(["400", "401", "403", "429"]),
                },
            }
        },
        "/tenants/{tenantId}/credentials/{id}/revoke": {
            "post": {
                "tags": ["Credentials"],
                "summary": "Revoke a credential",
                "description": (
                    "Revoke one credential in the caller tenant. " + PROPOSED +
                    " Revocation carries zero reactivation path. The platform writes an audit record "
                    "for the mutation. A second revoke returns a conflict problem."
                ),
                "operationId": "revokeCredential",
                "security": WRITE_SECURITY,
                "parameters": [
                    path_id("Opaque credential identifier. The client treats the value as opaque."),
                    {"$ref": "#/components/parameters/IdempotencyKey"},
                ],
                "requestBody": {
                    "required": False,
                    "content": {
                        "application/json": {
                            "schema": {"$ref": "#/components/schemas/CredentialRevokeRequest"}
                        }
                    },
                },
                "responses": {
                    "200": item_response("#/components/schemas/Credential", "Success. The platform returns the revoked credential."),
                    **errors(["400", "401", "403", "404", "409", "429"]),
                },
            }
        },
        "/tenants/{tenantId}/audit-events": {
            "get": {
                "tags": ["Audit"],
                "summary": "List audit events in the caller tenant",
                "description": (
                    "List audit events for the path tenant. " + PROPOSED +
                    " The platform returns zero secret values in audit records."
                ),
                "operationId": "listAuditEvents",
                "security": READ_SECURITY,
                "parameters": cursor_params([
                    query_param("action", "Filter by audit action label."),
                    query_param("entityType", "Filter by subject type label."),
                    query_param("entityId", "Filter by subject identifier."),
                ]),
                "responses": {
                    "200": list_response({"$ref": "#/components/schemas/AuditEvent"}),
                    **errors(["400", "401", "403", "429"]),
                },
            }
        },
        "/tenants/{tenantId}/devices": {
            "post": {
                "tags": ["Devices"],
                "summary": "Register a device",
                "description": (
                    "Register one controller device record. " + PROPOSED +
                    " Steady state device traffic runs over the device gateway protocol, not this REST call. "
                    "The platform writes an audit record for the mutation and returns zero device credential material."
                ),
                "operationId": "createDevice",
                "security": WRITE_SECURITY,
                "parameters": [{"$ref": "#/components/parameters/IdempotencyKey"}],
                "requestBody": {
                    "required": True,
                    "content": {
                        "application/json": {
                            "schema": {"$ref": "#/components/schemas/DeviceCreateRequest"}
                        }
                    },
                },
                "responses": {
                    "201": item_response("#/components/schemas/Device", "Created. The platform returns the new device record."),
                    **errors(["400", "401", "403", "409", "429"]),
                },
            }
        },
        "/health": {
            "get": {
                "tags": ["System"],
                "summary": "Get service health",
                "description": (
                    "Return a liveness status with zero authentication and zero tenant data. " + PROPOSED
                ),
                "operationId": "getHealth",
                "security": [],
                "responses": {
                    "200": {
                        "description": "Success. The platform returns a health status.",
                        "content": {
                            "application/json": {
                                "schema": {"$ref": "#/components/schemas/HealthStatus"}
                            }
                        },
                    },
                    **errors(["429"]),
                },
            }
        },
    },
    "components": {
        "securitySchemes": {
            "oauth2ClientCredentials": {
                "type": "oauth2",
                "description": (
                    "Proposed partner authentication. The integrator uses a client credentials grant. "
                    "Tenant scope comes from token claims granted at application registration. "
                    "Scope names in this scheme stay Proposed pending registration records."
                ),
                "flows": {
                    "clientCredentials": {
                        "tokenUrl": "https://api.example.invalid/oauth/token",
                        "scopes": {
                            "integrator.read": "Proposed read scope for partner reads.",
                            "integrator.write": "Proposed write scope for partner mutations.",
                        },
                    }
                },
            },
            "bearerAuth": {
                "type": "http",
                "scheme": "bearer",
                "bearerFormat": "JWT",
                "description": (
                    "Proposed bearer token alternative for a partner client that holds a token from "
                    "a user session or a service account session. Token lifetimes stay Unknown."
                ),
            },
        },
        "parameters": {
            "Cursor": {
                "name": "cursor",
                "in": "query",
                "required": False,
                "description": "Opaque cursor from the paging envelope of the prior response. The client sends zero cursor for the first page.",
                "schema": {"type": "string"},
            },
            "Limit": {
                "name": "limit",
                "in": "query",
                "required": False,
                "description": "Maximum records per page. Proposed ceiling 500. A larger value returns a validation failure problem.",
                "schema": {"type": "integer", "minimum": 1, "maximum": 500},
            },
            "Sort": {
                "name": "sort",
                "in": "query",
                "required": False,
                "description": "Sort field with a - prefix for descending order. Unknown sort fields return a validation failure problem.",
                "schema": {"type": "string"},
            },
            "IdempotencyKey": {
                "name": "Idempotency-Key",
                "in": "header",
                "required": True,
                "description": (
                    "Client generated key for one mutating intent, scoped to tenant, subject, and endpoint. "
                    "A repeated key with an identical body replays the stored response with zero state change. "
                    "A repeated key with a different body returns a conflict problem. Retention window Unknown."
                ),
                "schema": {"type": "string", "minLength": 1},
            },
        },
        "schemas": {
            "Problem": {
                "type": "object",
                "description": "RFC 9457 problem details. Proposed.",
                "required": ["type", "title", "status", "detail", "instance"],
                "properties": {
                    "type": {
                        "type": "string",
                        "format": "uri",
                        "description": "Problem type identifier. Clients branch on the type suffix.",
                    },
                    "title": {"type": "string", "description": "Short human-readable problem summary."},
                    "status": {"type": "integer", "description": "HTTP status code for the problem."},
                    "detail": {"type": "string", "description": "Human-readable detail for this occurrence."},
                    "instance": {
                        "type": "string",
                        "description": "Path for this occurrence. Format stays Proposed.",
                    },
                    "traceId": {
                        "type": "string",
                        "description": "Extension member. Trace identifier for the request.",
                    },
                    "tenantId": {
                        "type": "string",
                        "description": "Extension member. Tenant identifier in the token claim scope where a tenant scope applies.",
                    },
                    "errorCode": {
                        "type": "string",
                        "description": "Extension member. Closed version 1 code list stays Proposed. Clients fall back to the HTTP status for an unknown code.",
                        "enum": [
                            "validation_failed",
                            "authentication_failed",
                            "tenant_mismatch",
                            "not_found",
                            "forbidden",
                            "precondition_failed",
                            "idempotency_conflict",
                            "locker_unavailable",
                            "rate_limited",
                            "device_offline",
                            "device_timeout",
                        ],
                    },
                },
            },
            "PageInfo": {
                "type": "object",
                "description": "Cursor pagination envelope. Proposed.",
                "required": ["nextCursor", "hasMore", "limit"],
                "properties": {
                    "nextCursor": {
                        "type": "string",
                        "description": "Opaque cursor for the next page. Clients follow the value until hasMore equals false.",
                    },
                    "hasMore": {"type": "boolean", "description": "True where a further page exists."},
                    "limit": {"type": "integer", "description": "Page size applied to the response."},
                },
            },
            "Tenant": {
                "type": "object",
                "description": "Tenant record. Field names follow the data dictionary entry for tenant, in words: slug, name, status, plan reference.",
                "required": ["id", "slug", "name", "status"],
                "properties": {
                    "id": {"type": "string", "description": "Opaque tenant identifier."},
                    "slug": {"type": "string", "description": "Platform-wide unique tenant slug."},
                    "name": {"type": "string", "description": "Tenant display name."},
                    "status": {"type": "string", "description": "Tenant status value. Enum values stay Proposed."},
                    "planId": {"type": "string", "description": "Versioned plan reference where a plan applies."},
                },
            },
            "TenantCreateRequest": {
                "type": "object",
                "description": "Create tenant request. Proposed.",
                "required": ["slug", "name"],
                "properties": {
                    "slug": {"type": "string", "description": "Platform-wide unique tenant slug."},
                    "name": {"type": "string", "description": "Tenant display name."},
                    "planId": {"type": "string", "description": "Versioned plan reference where a plan applies."},
                },
            },
            "Facility": {
                "type": "object",
                "description": "Facility record. Field names follow the data dictionary entry for facility, in words: name, address text, status.",
                "required": ["id", "tenantId", "name", "status"],
                "properties": {
                    "id": {"type": "string", "description": "Opaque facility identifier."},
                    "tenantId": {"type": "string", "description": "Owning tenant identifier from the token claim scope."},
                    "name": {"type": "string", "description": "Facility name."},
                    "addressText": {"type": "string", "description": "Site address text where recorded."},
                    "status": {"type": "string", "description": "Facility status value. Enum values stay Proposed."},
                },
            },
            "Locker": {
                "type": "object",
                "description": "Locker compartment record. Field names follow the data dictionary entry for compartment, in words: bank reference, unit number, size class, security level, state, device reference.",
                "required": ["id", "tenantId", "bankId", "unitNumber", "sizeClass", "securityLevel", "state"],
                "properties": {
                    "id": {"type": "string", "description": "Opaque locker identifier."},
                    "tenantId": {"type": "string", "description": "Owning tenant identifier."},
                    "bankId": {"type": "string", "description": "Parent locker bank identifier."},
                    "unitNumber": {"type": "string", "description": "Unit number within the parent bank."},
                    "sizeClass": {"type": "string", "description": "Size class eligibility value."},
                    "securityLevel": {"type": "string", "description": "Security level eligibility value."},
                    "state": {"type": "string", "description": "Locker state value. Enum values stay Proposed."},
                    "deviceId": {"type": "string", "description": "Bound device identifier where a device serves the locker."},
                    "accessibilityFlag": {"type": "boolean", "description": "Accessibility flag where recorded."},
                    "chargingCapable": {"type": "boolean", "description": "Charging capability flag where recorded."},
                },
            },
            "Assignment": {
                "type": "object",
                "description": "Assignment record. Field names follow the data dictionary entry for assignment, in words: compartment reference, holder type and reference, mode, status, window and hold timestamps.",
                "required": ["id", "tenantId", "compartmentId", "holderType", "holderRef", "mode", "status"],
                "properties": {
                    "id": {"type": "string", "description": "Opaque assignment identifier."},
                    "tenantId": {"type": "string", "description": "Owning tenant identifier."},
                    "compartmentId": {"type": "string", "description": "Assigned locker identifier."},
                    "holderType": {"type": "string", "description": "Holder class label."},
                    "holderRef": {"type": "string", "description": "Holder reference in tenant scope."},
                    "mode": {"type": "string", "description": "Assignment mode value. Enum values stay Proposed."},
                    "status": {"type": "string", "description": "Assignment status value. Enum values stay Proposed."},
                    "windowStart": {"type": "string", "format": "date-time", "description": "Term window start where the mode carries a window."},
                    "windowEnd": {"type": "string", "format": "date-time", "description": "Term window end where the mode carries a window."},
                    "holdUntil": {"type": "string", "format": "date-time", "description": "Hold expiry where a hold applies."},
                },
            },
            "AssignmentCreateRequest": {
                "type": "object",
                "description": "Create assignment request. Proposed.",
                "required": ["compartmentId", "holderType", "holderRef", "mode"],
                "properties": {
                    "compartmentId": {"type": "string", "description": "Locker identifier in the caller tenant."},
                    "holderType": {"type": "string", "description": "Holder class label."},
                    "holderRef": {"type": "string", "description": "Holder reference in tenant scope."},
                    "mode": {"type": "string", "description": "Assignment mode value. Enum values stay Proposed."},
                    "windowStart": {"type": "string", "format": "date-time", "description": "Term window start in UTC ISO 8601 form with a Z suffix."},
                    "windowEnd": {"type": "string", "format": "date-time", "description": "Term window end in UTC ISO 8601 form with a Z suffix."},
                    "holdUntil": {"type": "string", "format": "date-time", "description": "Hold expiry in UTC ISO 8601 form with a Z suffix."},
                },
            },
            "AssignmentReleaseRequest": {
                "type": "object",
                "description": "Release assignment request. Proposed.",
                "properties": {
                    "reason": {"type": "string", "description": "Release reason label where the caller records one."},
                },
            },
            "Credential": {
                "type": "object",
                "description": "Credential record with zero credential material. Field names follow the data dictionary entry for credential, in words: holder type and reference, credential type, expiry or use limit, status, issuing member. Secret hashes and template references stay out of this schema.",
                "required": ["id", "tenantId", "holderType", "holderRef", "credentialType", "status"],
                "properties": {
                    "id": {"type": "string", "description": "Opaque credential identifier."},
                    "tenantId": {"type": "string", "description": "Owning tenant identifier."},
                    "holderType": {"type": "string", "description": "Holder class label."},
                    "holderRef": {"type": "string", "description": "Holder reference in tenant scope."},
                    "credentialType": {"type": "string", "description": "Credential type value. Enum values stay Proposed."},
                    "status": {"type": "string", "description": "Credential status value. Enum values stay Proposed."},
                    "expiresAt": {"type": "string", "format": "date-time", "description": "Access expiry where an expiry applies."},
                    "useLimit": {"type": "integer", "description": "Use limit where a limit applies."},
                    "issuedBy": {"type": "string", "description": "Issuing tenant member identifier."},
                    "compartmentIds": {
                        "type": "array",
                        "items": {"type": "string"},
                        "description": "Locker identifiers in the credential scope.",
                    },
                },
            },
            "CredentialRevokeRequest": {
                "type": "object",
                "description": "Revoke credential request. Proposed.",
                "properties": {
                    "reason": {"type": "string", "description": "Revocation reason label where the caller records one."},
                },
            },
            "AuditEvent": {
                "type": "object",
                "description": "Audit event record. Field names follow the data dictionary entry for audit event, in words: actor type and reference, action, entity type and identifier, correlation identifier, occurred timestamp. Snapshot payloads stay out of this schema.",
                "required": ["id", "tenantId", "actorType", "action", "entityType", "entityId", "occurredAt"],
                "properties": {
                    "id": {"type": "string", "description": "Opaque audit event identifier."},
                    "tenantId": {"type": "string", "description": "Owning tenant identifier."},
                    "actorType": {"type": "string", "description": "Actor class label."},
                    "actorRef": {"type": "string", "description": "Actor reference in tenant scope. Absent for system actions."},
                    "action": {"type": "string", "description": "Action label."},
                    "entityType": {"type": "string", "description": "Subject type label."},
                    "entityId": {"type": "string", "description": "Subject identifier."},
                    "correlationId": {"type": "string", "description": "Mutation correlation identifier."},
                    "occurredAt": {"type": "string", "format": "date-time", "description": "Action timestamp in UTC ISO 8601 form."},
                },
            },
            "Device": {
                "type": "object",
                "description": "Device record with zero credential material. Field names follow the data dictionary entry for device, in words: device code, device role, manufacturer, model, firmware version, protocol version, status. The device credential hash stays out of this schema.",
                "required": ["id", "deviceCode", "deviceRole", "status"],
                "properties": {
                    "id": {"type": "string", "description": "Opaque device identifier."},
                    "tenantId": {"type": "string", "description": "Owning tenant identifier after binding. Absent before binding."},
                    "deviceCode": {"type": "string", "description": "Platform-wide unique device code."},
                    "deviceRole": {"type": "string", "description": "Device role value such as controller, gateway, or reader. Enum values stay Proposed."},
                    "manufacturer": {"type": "string", "description": "Manufacturer label where recorded."},
                    "model": {"type": "string", "description": "Model label where recorded."},
                    "firmwareVersion": {"type": "string", "description": "Firmware version where recorded."},
                    "protocolVersion": {"type": "string", "description": "Protocol version where recorded."},
                    "status": {"type": "string", "description": "Device status value. Enum values stay Proposed."},
                },
            },
            "DeviceCreateRequest": {
                "type": "object",
                "description": "Register device request. Proposed.",
                "required": ["deviceCode", "deviceRole"],
                "properties": {
                    "deviceCode": {"type": "string", "description": "Platform-wide unique device code."},
                    "deviceRole": {"type": "string", "description": "Device role value. Enum values stay Proposed."},
                    "facilityId": {"type": "string", "description": "Facility identifier for the enrolment scope where the caller names one."},
                    "manufacturer": {"type": "string", "description": "Manufacturer label."},
                    "model": {"type": "string", "description": "Model label."},
                    "firmwareVersion": {"type": "string", "description": "Firmware version."},
                    "protocolVersion": {"type": "string", "description": "Protocol version."},
                },
            },
            "HealthStatus": {
                "type": "object",
                "description": "Health status response. Proposed.",
                "required": ["status"],
                "properties": {
                    "status": {"type": "string", "enum": ["ok"], "description": "Liveness value."},
                    "version": {"type": "string", "description": "Service version string where the platform publishes one."},
                },
            },
        },
    },
}


def main():
    tenant_param = {
        "name": "tenantId",
        "in": "path",
        "required": True,
        "schema": {"type": "string"},
        "description": "Tenant identifier in the path. Gateway compares it with the token tenant claim before handlers run (GL-14, IFR-003).",
    }
    for path, item in SPEC["paths"].items():
        if path.startswith("/tenants/{tenantId}/"):
            item["parameters"] = [tenant_param]
    text = json.dumps(SPEC, indent=2, ensure_ascii=False) + "\n"
    SPEC_PATH.write_text(text, encoding="utf-8")
    print(f"wrote {SPEC_PATH} ({len(text.encode('utf-8'))} bytes)")


if __name__ == "__main__":
    main()
