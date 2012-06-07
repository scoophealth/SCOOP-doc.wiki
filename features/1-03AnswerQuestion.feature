# Author: Morgan Price
# Date Modified: 04-May-2012

Feature: Answer a Question
    In order to Answer a question within a clinic (EMR instance)
    The End Point should be able to 
    Compile an answer for the clinic.


Scenario: NAME
    Given A valid question that was submitted to the End Point
    And it has been accepted by the Practitioner
    When the End Point is ready to answer the question
    Then the End Point performs the queries and prepares the answer for submission to the questioning hub.


Examples: Question
 | Site | Numerator | Denominator |
 |  A   |     70    |      300    |
 |  B   |     40    |      200    |
 |  C   |    202    |      500    |