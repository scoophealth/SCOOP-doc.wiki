# PDC-SCOOP Inception User Stories

This is a summary of the user stories that are being planned to be part of the inception phase of the development for SCOOP. This phase marks the start of co-development between the Physician Data Collaborative and the SCOOP project.

These are documented as [[use case maps|http://jucmnav.softwareengineering.ca/ucm/pub/UCM/VirLibHcii03/HCII03.pdf]] (the diagrams) and then written as features using [[the gherkin language|https://github.com/cucumber/cucumber/wiki/Gherkin]].

## Provide Care

[[/inception/ProvideCare.png]]

    In order to improve one's health and address illness
    A patient should be able to 
    Seek care of a qualified health professional, who will document the care appropriately in their EMR.


## Encode a Query

[[/inception/encodequery.png]]

    In order to translate a research question into something that can be utilized by the network
    A Network Question Manager should be able to
    Encode the specified question in the Hub so it can be stored and later executed on the network.


## Manage Queries
[[/inception/ManageQueries.png]]

Feature: Manage Queries

    In order to ensure the hub has the most appropriate set of queries that can be easily executed
    A Network Question Manager should be able to
    Manage the current stored and active queries on the hub, editing, removing and creating query sets (groups of related queries that should be run at an end point in sequence).


## Execute Query / Query Set
[[/inception/ExecuteQueries.png]]

    In order to have the network answer a clinical question (research, QI, evaluation)
    A Network Question Manager should be able to
    Execute a valid query (or query set) from the hub so that it is distributed to the active end points and responses are returned and processed.


## Update End Point Data
[[/inception/updateendpointdata.png]]

    In order to answer questions with up to date information
    The Practice should be able to 
    update the data in the end point with any changed information from the EMR at regular intervals (e.g. nightly)


## Manage Network
[[/inception/ManageNetwork.png]]

    In order to ensure the network is up to date,
    The Network Question Manager (guided by Network Governance) should be able to 
    Update users, review and report on audit logs, and manage end point connections.

 

## Manage End Point
[[/inception/ManageEndPoint.png]]

    In order to ensure a practice's end point is working and appropriately connected to the right hub(s),
    The Practice Question Manager (guided by the practice) should be able to 
    Review the end point, updating users, reviewing audit logs, review questions answered and the answers, and manage hub connections.


















