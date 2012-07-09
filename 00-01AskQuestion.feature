```
# Author: Morgan Price
# Date Modified: 07-Jun-2012


Feature: 00-01 Ask age profile question
    In order to view the age profile of the network, the
    Network Question Manager should be able to
    Ask the network for the current profile of the age demographics of the patients in the network EMRs, broken down by gender.

Scenario: Document question for age groupings of 1 year, by gender
    Given that the Question Manager is logged in to the Hub
    And that the question has a clear definition
    And the patient population is defined
    When the question manager creates an Age Profile question
    And selects age bracket of 1 year 
    And selects an age breakdown by gender
    Then the Hub will validate and save the question.

Scenario: Submit Question to the Network
    Given the Network Question Manager is logged in
    And has a validated age profile question
    When a Question Manager sends the question to the network participants
    Then the question is sent and logged to each end point in the network
```