# PDC-SCOOP Inception User Stories

This is a summary of the user stories that are being planned to be part of the inception phase of the development for SCOOP. This phase marks the start of co-development between the Physician Data Collaborative and the SCOOP project.

These are documented as use case maps (the diagrams) and then written as features using [[the gherkin language|https://github.com/cucumber/cucumber/wiki/Gherkin]].

## Provide Care

[[/inception/ProvideCare.png]]

Feature: Provide Care
<<<<<<< HEAD

'''gherkin
=======
'''   
>>>>>>> 7c5e8d86544bc2fc59dcc273f17ecf139e6d26cb
In order to improve one's health and address illness
A patient should be able to 
Seek care of a qualified health professional, who will document the care appropriately in their EMR.
''''
<<<<<<< HEAD


=======
 
>>>>>>> 7c5e8d86544bc2fc59dcc273f17ecf139e6d26cb

## Encode Query

[[/inception/encodequery.png]]

<<<<<<< HEAD
Feature: Encode a Query
'''gherkin
In order to translate a research question into something that can be utilized by the network
A Network Question Manager should be able to
Encode the specified question in the Hub so it can be stored and later executed on the network.
'''
=======
** Feature: Encode a Query **
'''
In order to translate a research question into something that can be utilized by the network
A Network Question Manager should be able to
Encode the specified question in the Hub so it can be stored and later executed on the network.
>>>>>>> 7c5e8d86544bc2fc59dcc273f17ecf139e6d26cb

## Manage Queries
[[/inception/ManageQueries.png]]


## Execute Query / Query Set
[[/inception/ExecuteQueries.png]]


## Update End Point Data
[[/inception/updateendpointdata.png]]


## Manage Network
[[/inception/ManageNetwork.png]]


## Manage End Point
[[/inception/ManageEndPoint.png]]




















## OLD

### [[Feature 01-01|01-01AskQuestion.feature]]: Ask a Question of the Network

In order to ask the question on polypharmacy in the elderly
Question Manager should be able to 
Code the question 'How many patients over the age of <AgeLimit> are on more than <MedNum> medications as documented in the EMR?' and submit the question to all network End Points.

### [[Feature 01-02|01-02ReviewQuestions.feature]]: Review Questions

In order to review questions and decide on what questions I want to support
A Practice Question Manager should be able to
See a list of active questions from questioners in the network and review which questions they want to answer or not.

### [[Feature 01-03|01-03AnswerQuestion.feature]]: Answer Question

In order to Answer a question within a clinic (EMR instance)
The End Point should be able to
Compile and submit an answer for the clinic back to the questioner.

### [[Feature 01-04|01-04SubmitAnswer.feature]]: Submit an Answer

In order to submit an Answer to a question form a clinic (EMR instance)
The End Point should be able to
Connect to the questioning Hub and submit the completed answers.

### [[Feature 01-05|01-05CollectAnswer.feature]]: Collect Answer

In order to answer a question across the network,   
The Hub should be able to  
Receive an answer (of some kind) from each End Point it submitted a question to.

### [[Feature 01-06|01-06AggregateAnswers.feature]]: Aggregate Answers

In order to complete the question answering
The Questioning Hub should be able to
Aggregate set of answers as they arrive back to the Hub, ensuring that all responses are collected (either answers or rejections) and tracking the ones that have not yet returned.

### [[Feature 01-07|01-07InterpretAnswer.feature]]: Interpret Answer

In order to complete the question answering
The Question Manager should be able to
Review the aggregated answers and sufficient meta data to describe quality of response to make a meaningful interpretation of the answer.
