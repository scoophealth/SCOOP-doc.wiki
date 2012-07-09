# Author: Morgan Price
# Date Modified: 04-May-2012

Feature: Submit an Answer
    In order to submit an Answer to a question form  a clinic (EMR instance)
    The End Point should be able to 
    Connect to the questioning Hub and submit the completed answers.


Scenario: Submit Answer
    Given One or more completed answer
    And the Practitioner has reviewed and approved the answer(s) or previously agreed to automatically submit the answer(s)
    When the Questioning Hub is available
    Then the End Point submits the completed answers to the questioning hub.


Scenario: Unable to Submit Answer
    Given One or more completed answer
    And the Practitioner has reviewed and approved the answer(s) or previously agreed to automatically submit the answer(s)
    When the Questioning Hub is not available within a specified period of time.
    Then the End Point flags that completed answers cannot be submitted to the Questioning Hub.

