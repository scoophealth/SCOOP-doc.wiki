This wiki page covers the outline of how the system and components for SCOOP Iteration 10 will be tested.

## Introduction

See the [[SCOOP Overview|SCOOP-Design]] for an introduction to the project. Further matierial can be found on the [project website](http://scoop.leadlab.ca/scoop-overview).

Specifically this iteration is focused on enhancing an EMR (OSCAR) to better support interaction with an EMR adapter.

### Goals and Objectives

Overall project goals are outlined clearly on the [project website](http://scoop.leadlab.ca/scoop-overview).

Objectives for this iteration are detailed in the [[Iteration 10 Requirements|Iteration-10-Requirements]].

### Statement of Scope

The scope of Iteration 10 is to implement the queries defined in IT6, as well as test the deployment plan created in IT7 for live production.

## Test Plan

Testing is outlined in accordance with the [[requirements|Iteration-10-Requirements]]. Testing is oriented by two different kinds of analysis:
* _Validation_ - "Are we building the right system? Validation is concerned with checking that the system will meet the customer’s actual needs."
* _Verification_ - "Are we building the system right? Verification is concerned with whether the system is well-engineered, error-free, and so on. Verification will help to determine whether the software is of high quality, but it will not ensure that the system is useful."

See [this article for more explanation](http://www.easterbrook.ca/steve/?p=2030).

### Software to be Tested

* OSCAR EMR
* hQuery Gateway
* hQuery Composer

### Testing Strategy

#### Verification

* __Oscar F1__
	1. _Automated Acceptance Test Framework (Selenium)_. Need to populate a test database - then export the e2e record for a specifed patient. The presence of an e2e file in a known location indicated the functional requirement is met. File should be removed at the end of the test. Test database should be purged at the end of the test.  
* __Oscar F2__
	1. _Automated Acceptance Test Framework (Selenium)_. Need to populate a test database - then export the e2e record for all patients. The presence of the correct number of e2e files in a known location indicates the functional requirement is met. Files should be removed at the end of the test. Test database should be purged at the end of the test.
* __Oscar F3__
	1. _Automated Acceptance Test Framework (Selenium)_. Need to populate a test database - then export the e2e record through the scheduler. The presence of the correct number of updated e2e files in a known location indicates the functional requirement is met. Files should be removed at the end of the test. Test database should be purged at the end of the test.
* __Oscar NF1__
	1. _Automated Unit Testing Framework (JUnit) / Automated Mocking Framework (Mockito)_
		* Ensure xml schema validation via boolean assertion
		* Ensure schematron validation via boolean assertion
	2. _Manual Test Scenarios_
		* Ensure more complex conformance conditions
* __Oscar NF2__
	* If NF1 is verified, meaning that E2E is fully-supported, then NF2 must be true as well. Meaning the document contains the minimum data in order to be considered xml valid.
* __Oscar NF3__
	1. _Automated Unit Testing Framework (JUnit) / Automated Mocking Framework (Mockito)_. This is more of a constraint on Oscar F2(export all patients). Can use the unit testing framework to time the export - the have a boolean assertion to ensure it is less than the time limit.
		* Dependency on having sufficient number of test patients.
* __Oscar NF4__
	1. _Manual Test Scenario_.
* __Oscar NF5__
	1. _Manual Test Scenario_. Could implement a template for the OntarioMD data portability spec - then compare the output from this feature to the output from the existing feature in Oscar.

* __hQuery NF1__
	1. _Automated Unit Testing Framework (Minitest)_
		* Ensure all unit tests pass
	2. _Manual Test Scenarios_
		* Manually load in an E2E document and verify that it works
* __hQuery NF2__
	* _Automated Unit Testing Framework (Minitest)_		* Ensure all unit tests pass on Ruby 1.9.3 platform


#### Validation

This is somewhat subjective. High-level ideas for validation could include user acceptance testing with scenarios created for this purpose.

For non-functional requirements, perhaps validation could be performed via code walk-throughs.

* __Oscar F1__
	1. _Manual Test Scenario_.
* __Oscar F2__
	1. _Manual Test Scenario_.
* __Oscar F3__
	1. _Manual Test Scenario_.
* __Oscar NF1__
	1. _Manual Test Scenario_. Select the E2E template when exporting patients.
* __Oscar NF2__
	1. _Manual Test Scenario_. Select all relevant sections in the form.
* __Oscar NF3__
	1. _Manual Test Scenario_.
* __Oscar NF4__
	1. _Manual Test Scenario_.
* __Oscar NF5__
	1. _Manual Test Scenario_.

* __hQuery NF1__
	1. _Manual Test Scenario_. Issue a rest call containing an E2E document to gateway.
* __hQuery NF2__
	1. _Manual Test Scenario_. Run unit tests while on Ruby 1.9.3.

### Test Procedure

* Given an OSCAR EMR with the test data and patients loaded, the user will manually export individual patient summary documents for all patients as a batch.
* Scheduler testing will be done by initializing the scheduled job and allowing the process to export individual patient summary documents for recently updated patients as a batch.
* Using the Map and Reduce functions specified on [[Iteration 10 Architecture|Iteration-10-Architecture]], issue and execute the query on both hQuery endpoints.
* Given a known input with the test patient data, the test passes if and only if the query results match what was expected.
* Any unit tests available should be run and none of them should fail.
