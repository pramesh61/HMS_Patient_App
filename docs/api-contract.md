# Mobile API contract

The Flutter UI currently runs against local demo data. Connect it to a backend service rather than exposing MySQL to mobile devices. The existing Java project has `login`, `patient_info`, `Room`, `Department`, `EMP_INFO`, and `Ambulance` tables; these endpoints provide a safe migration path.

## Authentication

`POST /v1/auth/session`

```json
{ "email": "reception@hospital.example", "password": "..." }
```

Return a short-lived access token and refresh token in a secure, platform-appropriate flow. The API must enforce roles such as `reception`, `billing`, `clinician`, and `administrator`.

## Core resources

| Mobile flow | Endpoint | Notes |
| --- | --- | --- |
| Dashboard | `GET /v1/dashboard` | Returns room counts and current admissions. |
| Patients | `GET/POST /v1/patients` | Search should be server-side and role-aware. |
| Patient update | `PATCH /v1/patients/{patientId}` | Send an optimistic-version value to prevent overwrites. |
| Rooms | `GET /v1/rooms?availability=available` | Never trust a cached room at admission time. |
| Admission | `POST /v1/admissions` | Atomically creates the admission and reserves the room. |
| Discharge | `POST /v1/admissions/{id}/discharge` | Atomically frees the room and returns an immutable receipt. |
| Directories | `GET /v1/departments`, `GET /v1/employees`, `GET /v1/ambulances` | Restrict private contact fields by role. |
| Chat | `POST /v1/support/messages` | Log consent and route urgent messages to staff; do not present it as clinical advice. |

## Receipt response

The discharge endpoint should create a permanent, server-generated receipt number and return all money in integer paisa to avoid rounding errors:

```json
{
  "receiptId": "RC-240921",
  "patientId": "PT-24018",
  "issuedAt": "2026-07-20T09:20:00Z",
  "currency": "NPR",
  "items": [
    { "label": "Room 201 × 2 days", "amountPaisa": 100000 },
    { "label": "Registration", "amountPaisa": 50000 }
  ],
  "depositPaisa": 250000,
  "balancePaisa": -100000,
  "paymentStatus": "refund_due"
}
```

## Security requirements

- HTTPS only; certificate pinning for production builds where appropriate.
- Server-side authorization on every patient, billing, and ambulance request.
- Never put MySQL passwords, API secrets, or payment credentials in the app.
- Audit every create, update, view, discharge, and receipt action with actor and timestamp.
- Encrypt sensitive data at rest, minimize offline data, and implement retention policies for the jurisdiction where the hospital operates.
