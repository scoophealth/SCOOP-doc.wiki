# Author: Morgan Price
# Date Modified: 14-Feb-2013

Feature: Join a Hub
    In order to participate in a network of his or her choosing
    The Practice Question Manager should be able to 
    Discover and give permission to a particular Hub to 

Scenario: Known Hub 
    Given that the practitioner knows about a particular Hub
    And has the compatible components installed in their practice
    But is not currently a participant in the network
    When the Practice Question Manager decides to join a Hub
    And submits to join the hub
    Then the Hub will acknowledge receipt of the request
    And the Hub will record the End Point in its list of partnered End Points.


#Scenario: Unknown Hub 
#    Hub Discovery is currently not in scope.