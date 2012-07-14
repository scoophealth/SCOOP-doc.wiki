# Iteration 01 Feature List

This is a summary of the features in scope for Iteration 1. NOTE: the individual feature documents are the source of truth if there is any discrepancy, this list is a copy.

There is a set of example question / answer pairs below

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

## Example Parameters and Output

NOTE: for this iteration we are using a single end point.

These do not represent any specific data set. Response lists # of patients who meet the criteria of the total number of people in that age group in the network.


<table>
	<TR>
	  <TH>Age Range</TH>
	  <TH>Gender</TH>
 	  <TH>MedNum</TH>
	  <TH>Response</TH>
	</TR>
	<TR>
		<TD>65-130</TD>
		<TD>Both</TD>
		<TD>5</TD>
		<TD>65 of 100</TD>
	</TR>
	<TR>
		<TD>70-130</TD>
		<TD>Both</TD>
		<TD>6</TD>
		<TD>30 of 60</TD>
	</TR>
	<TR>
		<TD>85-130</TD>
		<TD>Both</TD>
		<TD>9</TD>
		<TD>12 of 20</TD>
	</TR>

