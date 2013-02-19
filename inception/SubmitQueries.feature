# Author: Morgan Price
# Date Modified: 14-Feb-2013

Feature: Submit Queries to the Network
    In order to answer a stakeholder question
    The Question Manager should be able to 
    run a previously validated query from the list of queries on the Hub on the network.

  Scenario: Submit a Query
    Given at least one validated query has been created 
    And it is stored on the Hub
    And the Question Manager has access to the Hub
    When a Question Manager selects the query
    And sends the query to the network participants
    Then the question is sent to each end point in the network
    And the transactions are logged 

  Scenario: Submit a Query Set
    Given more than one related, validated query has been created 
    And they are stored on the Hub
    And the Question Manager has access to the Hub
    And there is at least one End Point paired with the Hub
    When a Question Manager selects the queries
    And sends the queries to the network participants
    Then the questions are sent to each end point in the network
    And the transactions are logged 