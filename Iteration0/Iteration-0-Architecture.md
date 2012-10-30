This wiki page describes the architecture for Iteration0 of the SCOOP project. The goal of this iteration is to explore the proposed components, familiarize ourselves with them, and ensure that they will work together. 

## Context

[[images/architecture/IT0-Context.png]]

This iteration is being deployed to a laboratory environment (non production). All components reside "virtually" in the same location. Meaning we've abstracted certain security controls from the design (e.g. traversing firewalls).

There is only one practice being simulated in this iteration.

In the context of the system it is noteworthy that there are no new software applications being developed. Each component illustrated in this section is an existing Open Source product.

**SCOOP Hub** This is the application that the researcher uses to ask a "question" of the Research Network. Anticipated that this hQuery Composer will be this component.

**SCOOP Gateway** This application holds patient information in a structure that is able to be queried. It then receives, interprets, and responds to requests from the SCOOP Hub. Expected that hQuery Gateway will be this component.

**ETL Tool** On a nightly schedule, extracts information from the EMR, transforms it into a standard structure, and sends it to the SCOOP Gateway component. We are evaluating Mirth Connect for this purpose.

**EMR** The point of care system that the provider uses. For this and subsequent iterations this will be OSCAR.


## Functional View

## Constraints

..etc..