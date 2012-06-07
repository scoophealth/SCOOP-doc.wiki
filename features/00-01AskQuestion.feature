# Author: Morgan Price
# Date Modified: 07-Jun-2012

Feature: 00-01 Ask age profile

In order to view the age profile of the network, the

Question Manager should be able to

Ask the network for the current profile of the age demographics of the patients in the network EMRs, broken down by gender.

```
Scenario: Document question
  Given that the Question Manager is logged in to the Hub
  And that the question has a clear definition
  And the patient population is defined
  When the question manager requests to create a question
  And the question manager creates an Age Profile question, selecting age brackets (i.e. 5 year groupings) and breakdown by gender or not
  Then the Hub will validate and save the question.


  Scenario: Submit Question to the Network
    Given a validated age profile question
    When a Question Manager sends the question to the network participants
    Then the question is sent and logged to each end point in the network

```