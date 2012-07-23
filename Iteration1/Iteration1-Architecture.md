This wiki page describes the architecture for Iteration1 of the SCOOP project. 

## Context

This iteration is being deployed to a laboratory environment (non production) at UVic.

There is only one practice being simulated in this iteration (i.e. one endpoint).

In the context of the system it is noteworthy that there are no new software applications being developed. Each component is an existing Open Source product.

**SCOOP Hub** This is the application that the researcher uses to ask a "question" of the Research Network. The hQuery Composer will be this component. We will use the built in query builder and javascript if needed.

**SCOOP Endpoint** This application holds patient information in a structure that is able to be queried. It then receives, interprets, and responds to requests from the SCOOP Hub. The hQuery Gateway will be this component. We will use the C32 CDA standard for this iteration and populate it with minimum data to answer the test question.

**ETL Tool** On a nightly schedule, extracts information from the EMR, transforms it into a standard structure, and sends it to the SCOOP Gateway component. Mirth Connect is being used for this purpose.

**EMR** The point of care system that the provider uses. For this and subsequent iterations this will be OSCAR 12.x.

We will need to find a test data set that includes simulated patient DoB, gender, and coded medication information.

VPN connections will be used to create security in this iteration.

## Functional View

## Constraints

..etc..