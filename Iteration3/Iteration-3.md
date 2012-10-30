# Iteration 3 - Labs Glorious Labs

## Question(s) Being Answered:

> What is the rate of monitoring for metabolic complications for those patients on atypical antipsychotics in the network? Specifically, we will be answering:
> What is the prevalence of patients on olanzapine who have had a fasting glucose test in the last year.
> What is the prevalence of patients on olanzapine who have had a fasting cholesterol test in the last year.

## Rationale:

This iteration is about getting SCOOP to import laboratory results data from the EMR. On one hand lab data is easy to handle: results are typically quite structured with values, units, normal ranges, etc all coming from the laboratory equipment; LOINC is well defined; and the information is all point in time observations. On the other hand, laboratory results are complex: there are multiple laboratories providing results and there are a lot of similar results with different codes depending on the specific source system (e.g. there are multiple a1c tests with different codes beccause they use different machines / reagents). To be clinically meaningful, SCOOP will need compare potentially similar tests. By focusing this iteration solely on adding labs, we add a useful chunk of functionality.

## Features:

*To be added*