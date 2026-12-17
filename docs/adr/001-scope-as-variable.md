# ADR 001: Scope as a module variable instead of fixed management groups

**Status:** Accepted
**Date:** 2026-12-17

## Context

A typical Azure landing zone organizes subscriptions under a management group hierarchy
and assigns policies at that level. The lab environment is an Azure for Students subscription
inside a university tenant, where management groups cannot be created.

Small businesses often have the same reality: a single subscription and no management group design.

## Decision

Every module that assigns policies or roles receives its target scope as a variable
(`scope_id`). In the lab, the scope is the subscription and its resource groups.
Zones (platform management, connectivity, production and non-production workloads)
are modeled as resource groups.

## Consequences

- The same modules work for a single-subscription SMB and for an enterprise with management groups;
  moving up only requires passing a management group ID as `scope_id`.
- Policy inheritance across multiple subscriptions is not demonstrated in the lab.
- Resource groups give a weaker isolation boundary than subscriptions; this is documented as a trade-off.
