# Author: Morgan Price
# Date: 21-Feb-2013

Feature: Manage Network
    In order to ensure the network is up to date,
    The Network Question Manager (guided by Network Governance) should be able to 
    Update users, review and report on audit logs, and manage end point connections.

 Scenario: Add Hub User
    Given Direction from Network Governance
    And the Network Question Manager 
    And the Network Question Manager has sufficient privileges 
    When the Network Question Manager needs to add a user to the Hub
    Then the new user can be added
    And a temporary password is created
    And the transactions are logged.

Scenario: Remove Hub User

Scenario: Review Audit Logs

Scenario: Review Active End Points

# QUESTIONS:
# - I am not clear on how end points are removed / added (i.e. where is this managed in HQuery)