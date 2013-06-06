# Author: Morgan Price
# Date: 21-Feb-2013

Feature: Manage EndPoint
    In order to ensure a practice's end point is working and appropriately connected to the right hub(s),
    The Practice Question Manager (guided by the practice) should be able to 
    Review the end point, updating users, reviewing audit logs, review questions answered and the answers, and manage hub connections.

Scenario: Add End Point User
    Given Practice Question Manager is Logged into the End Point
    When the PracticeQuestion Manager needs to add a user on the End Point
    Then the new user can be added
    And a temporary password is created
    And the transactions are logged.

Scenario: Deactivate End Point User
    Given Practice Question Manager is logged into the End Point
    When the Practice Question Manager needs to deactivate a user on the End Point
    Then an existing user can be deactivated
    And that user can no longer access the End Point
    And the transactions are logged.

Scenario: Review End Point Audit Logs
    Given the Practice Question Manager is logged into the End Point
    When the Practice Question Manager reviews the audit logs
    Then the Practice Question Manager is able to see what questions have been posed to the End Point
    And what the question statuses (pending, complete)
    And who has accessed the End Point

Scenario: Review Active Questions
    Given the Practice Question Manager is logged into the End Point
    When the Practice Question Manager reviews active questions
    Then the End Point displays any active questions.

Scenario: Manage Hub Relationships
    Given the Practice Question Manager is logged into the End Point
    And there is one or more known network Hubs
    Then the Practice Question Manager can in the End Point adjust the relationships with those hubs (e.g. stop)

    