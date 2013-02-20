# Author: Morgan Price
# Date Modified: 20-Feb-2013

Feature: Encode a Query
    In order to translate a research question into something that can be utilized by the network
    A Network Question Manager should be able to
    Encode the specified question in the Hub so it can be stored and later executed on the network. 


<<<<<<< HEAD
Scenario: Valid and Codable Question that uses the GUI
=======
Scenario: Valid and Codable Population Question 
>>>>>>> 34d0d7cf47f9ddcba76e562c7adca8d42caf94d9
    Given a well defined question
    And support from Network Governance to encode the question
    When the Network Question Manager has the defined question
    Then the Network Question Manage will 
    code the patient population (i.e. denominator)
    And code the measurement of the sub population of interest (i.e. the numerator).
<<<<<<< HEAD
    And the Hub will store the query as javascript.


Scenario: Valid and Codable Question using Javascript
    Given a well defined question
    And support from Network Governance to encode the question
    But it cannot be described by GUI tools in the Hub
    When the Network Question Manager has the defined question
    Then the Network Question Manage will 
    code the query using Javascript 
    And validate the javascript query
    And store the query in the hub.
=======
>>>>>>> 34d0d7cf47f9ddcba76e562c7adca8d42caf94d9


Scenario: Uncodable Question
    Given a question that is approved by the Network Governance
    But it is not well defined
    Then the Network Question Manager is unable to encode the question
    And will need to return the question to the questioner
    And flag the issues to Network Governance so future questions will be better structured.
