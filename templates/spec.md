# Spec: <FEATURE / TICKET ID>

> Executable spec — required before implementation. Block merges if any section empty.
> FRAME loop step: **R**equirements.

## 1. Context
<!-- Why this exists. Link tickets, prior art, stakeholder. -->

## 2. Goal State
<!-- One paragraph describing the world after this ships. Observable, not aspirational. -->

## 3. Non-Negotiable Constraints
<!-- Hard limits. Examples below — replace with yours. -->
- Performance: <e.g., p95 < 200ms>
- Security: <e.g., no PII in logs, mTLS only>
- Compatibility: <e.g., no breaking API changes>
- Compliance: <e.g., SOX-relevant change → CAB approval>

## 4. Risk Tier (ERM)
<!-- Pick one. High = mandatory human approval before merge. -->
- [ ] Tier 1 — Low (internal tool, no customer data)
- [ ] Tier 2 — Medium (customer-facing, no financial impact)
- [ ] Tier 3 — High (financial transactions, PII, regulated workflow)

## 5. Acceptance Tests
<!-- REQUIRED. At least 3. Format: Given/When/Then or executable test names. -->
1. Given <state>, when <action>, then <observable outcome>.
2.
3.

## 6. Rollback Conditions
<!-- What triggers a rollback. Define the kill switch. -->
- Trigger:
- Procedure:
- Data reconciliation steps:

## 7. Data Classification
<!-- IT Sec / GLBA / governance gate. -->
- Inputs touch: [ ] Public  [ ] Internal  [ ] Confidential  [ ] Restricted (PII/NPI)
- Model endpoints allowed: <e.g., internal-only, no external SaaS>
- Logging redaction needed: [ ] Yes  [ ] No

## 8. Owner & Reviewers
- Engineer:
- Compliance reviewer (Tier 2+):
- Security reviewer (Tier 3):

---
_Spec status: DRAFT | APPROVED | IMPLEMENTED_
