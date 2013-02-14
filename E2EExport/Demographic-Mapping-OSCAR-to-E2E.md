# E2E Mapping Demographics Section

## ISSUE 1:
- E2E has concept of Medication Event with 0..n to Prescription Events (plus dispensing and administration events).
- OSCAR currently only has prescription events.
    - There are additional flags such as longterm medication that could be useful, but do not map to medication event.

### Options:
- Map OSCAR Prescriptions 1:1 to E2E Medication Events (with additional details in the Prescription event mapped). This would result in a 1:1
- Derive E2E Medication Events from DINs prescribed in OSCAR

### Decision:
**Team meeting 01-Feb-2013**

In the E2E export we will derive Medication Events from active DIN# on OSCAR prescriptions. Then cluster those prescriptions in the E2E export as prescription events under a single Medication Event. This will result in a 1…n mapping a medication event to prescription events.

No DIN coded in OSCAR (i.e. custom med) will not be grouped but will show up as 1:1 medication event to prescribing event.



