# E2E Mapping Medications Section

The E2E Medications section contains data pertaining to the specific patient's active and historical medications. It aims to have as much data granularity as is available from the exporting EMR, and contain prescription, dispensing and administering data if available.

## General Assumptions

## Issues

### Issue 1

- E2E has concept of Medication Event with 0:n to Prescription Events (plus dispensing and administration events).
- OSCAR currently only has prescription events.

**Options**

- Map OSCAR Prescriptions 1:1 to E2E Medication Events (with additional details in the Prescription event mapped). This would result in a 1:1 mapping
- Derive E2E Medication Events from DINs prescribed in OSCAR

**Decision**  
_Team meeting 01-Feb-2013_

- In the E2E export we derive Medication Events from active DIN numbers on OSCAR prescriptions. We then cluster those prescriptions in the E2E export as prescription events under a single Medication Event. This will result in a 1:n mapping a medication event to prescription events.
- No DIN coded in OSCAR (i.e. custom med) entries will not be grouped but will show up as 1:1 medication event to prescribing event.

### Issue 2

- E2E contains a status flag of either active or completed in the Medication Event section. This field tells you whether the drug is still active for the patient or if its historical.
- E2E Medication Events represent a single drug, whereas a Prescription Event represents the times when a provider has prescribed the drug to the patient.
- OSCAR has a flag for "long term" medications, but may not necessarily enforce the same state over multiple prescriptions of the same drug.
- Medication records in OSCAR are inserted into the drugs table sequentially over time. This preserves the order of prescriptions created over time. OSCAR only records prescription events.

**Options**

- Move the status to each Prescription event and record it there
- Check the latest prescription's status for the drug and base the field off of that

**Decision**
_Team meeting 08-Feb-2013_

- We decided that the best course of action would be to check the most recent prescription for the drug. If it was flagged as longterm, it would be active irregardless of whether there is an active prescription at the time. If it wasn't flagged longterm, it would be flagged as active only if the prescription is still currently active.
- We could take advantage of the ordering of prescriptions OSCAR has - by reversing the order and sorting by DIN, we would have the same drugs sequentially in the list, and the order reversal would guarantee that the first encounter of the drug would be the most recent prescription recorded.

## Mapping