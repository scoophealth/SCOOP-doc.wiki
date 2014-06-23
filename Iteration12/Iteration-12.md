## Network Upgrades

This iteration is focused on wrapping up the implementation support for another EMR to join the SCOOP network as well as begin the transition from E2E 1.3 to E2E 1.35.

## Question(s) Being Answered:

This iteration will continue using a set of queries as a single batch or Query Set. These queries will be based on what was defined in IT6 and may expand on it as well as a set of Data Quality probes.

For more details on these queries, see [[IT12 Queries|Iteration-12-Queries]]

## Rationale:

Thusfar, the SCOOP network has only had intercompatibility with OSCAR EMR. Since SCOOP is designed to be EMR agnostic, bring in support from another EMR vendor for the SCOOP network would not only expand SCOOP's capabilities, but also expose places for improvement within the network's software.

The main goal this iteration is to complete the software implementation of exporing E2E documents from a non-OSCAR EMR and push those records into the query gateway via HTTP REST POST. Since the gateway supports E2E document imports, the gateway is capable of at least importing some of the content without modification.

After identifying parts of the import that are not functioning as intended, the secondary goal of this iteration is to begin updating the gateway's import libraries to handle E2E 1.35 input.

Secondary goals for this iteration includes:

- Investigating Data Quality from both the source and the processed outputs

## Features:

See [[Features for Iteration 12|Iteration-12-Feature-List]]
