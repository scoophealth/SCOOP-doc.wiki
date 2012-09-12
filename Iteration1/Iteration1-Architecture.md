This wiki page describes the architecture for Iteration1 of the SCOOP project. 

## Context

The architecture context is basically the same as the previous iteration although the way that this is realized has changed.

[[images/architecture/IT1-Context.png]]

This iteration is being deployed to a laboratory environment (non production) at UVic.

There is only one practice being simulated in this iteration (i.e. one endpoint).

## Systems View

[[images/architecture/IT1-Systems.png]]

**OSCAR**

**Mirth** Interface Engine - used for ETL purposes

**Mirth Rest Adaptor** web service relay. renames the patient summary document attachment because mirth's web service feature does not support attachment naming.

**hQuery gateway**

**hQuery composer**

**Scoop Endpoint** all the non-emr components that reside at a practice. indludes hquery gateway, Mirth, and Mirth Rest adapter

**hQuery Composer** connect practices. write questions. send them to clinics. view the results.

**SCOOP Hub** This is the application that the researcher uses to ask a "question" of the Research Network. The hQuery Composer will be this component. We will use the built in query builder and javascript if needed

## Constraints

..etc..