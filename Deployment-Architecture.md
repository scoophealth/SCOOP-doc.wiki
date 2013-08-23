This wiki page is meant to describe the architecture of a SCOOP initial deployment, covering the hardware and software requirements, hardware configuration, and any decisions made along the way.

## Assumptions
1. OSCAR is locally installed in the test clinics
2. OSCAR version 12.1 in all clinics with our SCOOP extensions
3. We will provide hardware for end points to he test clinics
4. OSP will be available to install end point.


## Data Flow Model

## Deployment Model

## Hardware Requirements

Availability of support (preferrably onsite) for extended period.
CPU, RAM, etc

## Hardware Configuration

Networking (how is it connected to the EMR and hub, etc)

## Software Requirements

Need to decide whether OSCAR exports all E2E records, differentials from previous export, etc.
If the later need mechanism for gateway to initiate a complete export in the event that all
records have to be dropped in the gateway.

Need to decide how query-gateway will update mongod records.  I suggest adding support for
verifying the usability of new records before deleting old records.  This should be done on
a patient by patient basis rather than by deleting the entire database and refreshing it as
we do now.

Need to decide whether E2E posts directly to query-gateway via the network or passes files through to be
loaded from the filesystem by query-gateway.


Security, fault tolerance, etc

## Software Configuration

How the software parts interact with each other, scheduling, etc

## Architecture Decisions

Decisions, scoping, etc