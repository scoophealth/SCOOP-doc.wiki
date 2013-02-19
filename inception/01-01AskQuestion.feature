# Author: Morgan Price
# Date Modified: 14-Feb-2013

Feature: Encode a Question of the Network
  In order to address the needs of the stakeholders who wish to ask questions of the network
  The Question Manager should be able to 
  Encode new, valid questions into the Hub for use in the network.

  Scenario: Encode GUI Supported Question
    Given that the Question Encoder is logged in
    And that the question has a clear definition
    And the patient population is defined
    And the criteria can be met through
    When the Question Encoder documents the question
    Then the Hub validates the question
    And offers to store the question so it can be run.

  Scenario: Encode a valid non-GUI Question
    Given that the Question Encoder is logged in
    And that the question has a clear definition
    And the patient population is defined
    And the criteria cannot be met through the Hub's GUI
    When the Question Encoder documents the question in javascript
    And submits the code to the Hub
    Then the Hub validates the question
    And offers to store the question so it can be run.

  Scenario: Encode a non valid Question
    Given that the Question Encoder is logged in
    And that the question has a clear definition
    And the patient population is defined
    And the criteria cannot be met through the Hub's GUI
    When the Question Encoder documents the question in javascript
    And submits the code to the Hub
    Then the Hub validates the question
    And offers to store the question so it can be run.

