# Author: Morgan Price
# Date Modified: 06-May-2012

Feature: Aggregate Answers
  In order to complete the question answering
  The Questioning Hub should be able to 
  Aggregate set of answers as they arrive back to the Hub, ensuring that all responses are collected (either answers or rejections) and tracking the ones that have not yet returned.


Scenario: Answer Received
    Given a question has been asked of one or more endpoints
    And the practitioner has agreed to answer the question
    And the endpoint has successfully answered the question
    When the end point is ready to submit an answer
    Then the Questioning Hub will receive and track the response

Scenario: Question Rejection Received
    Given a question has been asked of one or more endpoints
    But the practitioner has agreed to answer the question
    When the End Point is ready to submit its response
    Then the Questioning Hub will receive and track the response
    
Scenario: Aggregate Answers
    Given an active question
    And the questioning hub has received one or more answers from end points
    When the Question Manager reviews the question
    Then the Questioning Hub displays an aggregation of the individual answers to the active question
    
Scenario: Close Question
    Given an active question
    And there have been responses from one or more endpoints
    When the Question Manager determines that the question is sufficiently answered
    Then the Question Manager can close the question on the Question Hub.