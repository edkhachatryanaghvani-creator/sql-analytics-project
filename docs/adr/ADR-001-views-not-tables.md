# ADR-001: Use views (not tables) for the dw and mart layers

**Status:** Accepted · **Date:** 2026-12-29

## Context
The data is loaded once and is small (about 30 000 sales). KPIs should need no refresh job.

## Decision
Build `dw` and `mart` as views in the SQL project.

## Consequences
+ No refresh jobs; results are always current.
+ Logic is version-controlled and testable.
- Heavier queries may be slower; revisit with indexed views if needed.
