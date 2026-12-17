# ADR 002: User-assigned managed identities as stand-ins for Entra ID groups

**Status:** Accepted
**Date:** 2026-12-17

## Context

Best practice is to assign Azure roles to Entra ID groups, never to individual users.
In the lab tenant, creating Entra ID groups is blocked ("Insufficient privileges"),
while the account is Owner of the subscription.

## Decision

The identity module receives principal object IDs as variables
(for example `platform_owners_principal_id` and `developers_principal_id`).
In the lab, user-assigned managed identities are created and passed as those principals,
so role assignments are real and verifiable.

## Consequences

- Role assignment code is identical to production; only the principal IDs change.
- In a client environment, the variables receive existing group object IDs,
  or the module can be extended to create the groups when the tenant allows it.
- Managed identities cannot sign in interactively, so "user experience" per role
  is demonstrated through access checks, not through a real user session.
