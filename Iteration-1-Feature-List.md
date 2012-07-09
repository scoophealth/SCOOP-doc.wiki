# Iteration 1 Feature List

This is a summary of the features in scope for Iteration 1. NOTE: the individual feature documents are the source of truth if there is any discrepancy, this list is a copy.

### [[Feature 1-01|1-01AskQuestion.feature]]: Ask a Question of the Network

In order to ask the question on polypharmacy
Question Manager should be able to
Code the question 'How many patients (absolute and percentage) over the age of <AgeLimit> are on more than <MedNum> medications as documented in the EMR?' and submit the question to all network End Points.

### [[Feature 1-02|1-02ReviewQuestions.feature]]: Review Questions

In order to review questions and decide on what questions I want to support
A Practice Question Manager should be able to
See a list of active questions from questioners in the network and review which questions they want to answer or not.

### [[Feature 1-03|1-03AnswerQuestions.feature]]: Answer Question

In order to Answer a question within a clinic (EMR instance)
The End Point should be able to
Compile and submit an answer for the clinic back to the questioner.

### [[Feature 1-04|1-04SubmitAnswer.feature]]: Submit an Answer

In order to submit an Answer to a question form a clinic (EMR instance)
The End Point should be able to
Connect to the questioning Hub and submit the completed answers.

### [[Feature 1-05|1-05AggregateAnswers.feature]]: Aggregate Answer

In order to complete the question answering
The Questioning Hub should be able to
Aggregate set of answers as they arrive back to the Hub, ensuring that all responses are collected (either answers or rejections) and tracking the ones that have not yet returned.

### [[Feature 1-06|1-06InterpretAnswer.feature]]: Interpret Answer

In order to complete the question answering
The Question Manager should be able to
Review the aggregated answers and sufficient meta data to describe quality of response to make a meaningful interpretation of the answer.
