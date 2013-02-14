# E2E Mapping Demographics Section

The E2E Demographics section contains data pertaining to the specific patient that the record represents. Data such as name, age, gender, HIN, and birth date should be expected.

## General Assumptions

The concept of a demographic or a patient is relatively straightforward because the data involved uniquely identifies the patient represented in the record. We can assume that one E2E document represents one patient demographic, and that each demographic will have unique information associated with them for identification.

## Issues

### Issue 1

- HINs, or Health Identification Numbers can be entered by the user in OSCAR but isn't considered a mandatory field. It is possible for a patient to have a record without the HIN documented.
- E2E requires a HIN to be populated - the field cannot be left empty

**Decision**

- The HIN field in E2E will be populated with "000000000" should the HIN not be defined within OSCAR.

### Issue 2

- Birth Date within OSCAR is saved separately as day, month and year fields. E2E specifies birthdate as one field.

**Decision**

- The year, month and date are manually concatenated to create the expected E2E date output.

## Mapping

Relevant OSCAR DB Tables: demographic

Format: [OSCAR field] - [E2E field]

* HIN > id extension
* firstName > given name
* lastName > family name
* gender > gender
* genderDesc > gender description
* birthyear, birthmonth, birthdate > birthTime