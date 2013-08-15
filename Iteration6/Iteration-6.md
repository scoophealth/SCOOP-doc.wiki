## Setting up for Query Sets

This rapid 4 week iteration is focused on updating OSCAR's E2E exporter to version 1.3, updating hQuery's importer to handle E2E 1.3, and preparing a base set of queries for hQuery.

## Question(s) Being Answered:

_To be edited for IT6_

This iteration, we will be asking a set of queries as a single batch or Query Set. 

The Query Set will contain:

> What is the population profile for measuring BMI in the last two years for patients 12-19 years old?
> What is the population profile for measuring BMI in the last two years for patients >19 years old?
> What is the population profile for screening cholesterol in the last 5 years for males 35-65?
> What is the population profile for screening fasting glucose in patients over 45 years old?
> What is the population profile for measuring blood pressure in patients with a documented diagnosis of hypertension in the last year?
> What is the population profile for achieving a documented blood pressure of <=140/90 in the last year in patients with a documented diagnosis of hypertension in the last year?

For details, numerator and denominator calculations, see [[Queries for Iteration 6|Iteration-6-Queries]]


## Rationale:

_To be edited for IT6_

One of the elements needed for the overall design is the ability to run (and rerun) sets of queries. These can be related queries in the sense of multiple, related queries (e.g. data quality queries that support interpretation of the main query) or they may be a batch of queries that are run routinely (e.g. in the case of the AMCARE query set). 

The main goal of this iteration is to **develop the process and tools to manage routine query sets**. This would allow for hQuery to run at regular intervals, query sets of commonly asked asked questions that would be needed to be tracked over time such as for AMCARE or for a time series study.

Secondary goals for this iteration includes:

- Map E2E sections / data element to the complete set of AMCARE's current queries data requirements.
- Develop a subset of the AMCARE queries inside of hQuery in preparation for an AMCARE Exporter.
- Develop a query scheduler inside of hQuery.

To contain the scope of the query set, the sub-set of AMCARE queries has been chosen that should cover data elements that are currently included in the OSCAR E2E exporter. Additional mapping will occur in this iteration in preparation for including the full query set, once it has been documented and shared by AMCARE.

## Features:

_To be edited for IT6_

See [[Features for Iteration 6|Iteration-6-Feature-List]]

## Non-Functional Requirements

_To be edited for IT6_

- We need to discuss: hQuery versions and dependencies (including Ruby)
- Others

