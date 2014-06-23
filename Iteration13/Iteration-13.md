## OSCAR Upgrades

This iteration is focused on completing the transition from E2E 1.3 to E2E 1.35. This entails updating OSCAR's E2E export from version 1.3 to 1.35, as well as completing the updates on the gateway libraries to handle the new format.

## Question(s) Being Answered:

This iteration will continue using a set of queries as a single batch or Query Set. These queries will be based on what was defined in IT6 and IT10 and may expand on it as well as a set of Data Quality probes.

For more details on these queries, see [[IT13 Queries|Iteration-13-Queries]]

## Rationale:

As of IT12, OSCAR supports the E2E-DTC 1.3 EMR Conversion specification. The latest E2E version is 1.35, and contains some substantial changes and fixes. This iteration is focused on bringing the SCOOP network up to the E2E 1.35 standard. IT12 introduced E2E 1.35 import support on the gateway, but OSCAR remained on the 1.3 standard. As such, this iteration focuses on bringing OSCAR up to the same E2E 1.35 version.

Secondary goals for this iteration includes:

- Update gateway import libraries to handle more E2E 1.35 input
- Continue collaborating with another EMR vendor to bolster SCOOP network software integration
- Investigating Data Quality from both the source and the processed outputs

## Features:

See [[Features for Iteration 13|Iteration-13-Feature-List]]
