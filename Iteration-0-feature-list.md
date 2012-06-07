### Feature 0-01: Ask age profile

```Feature 0-01: Ask age profile
In order to view the age profile of the network, the
Question Manager should be able to
Ask the network for the current profile of the age demographics of the patients in the network EMRs, broken down by gender.
````

### Feature 0-02: Review Age Profile Question

In order to review the age profile question and decide on whether to support it

A Practice Question Manager should be able to

See the age profile question and accept / reject it.


### Feature 0-03: Answer Age Profile Question

In order to Answer Age Profile Question within a clinic (EMR instance)

The End Point should be able to

Compile an answer for the clinic back to the questioner that shows the frequency of patients by age group and gender.

### Feature 0-04: Submit Age Profile Response

In order to submit an Age Profile Answer from a clinic (EMR instance)

The End Point should be able to

Connect to the questioning Hub and submit the completed Age Profile Response.

### Feature 0-05: Aggregate Age Profile Responses Across the Network

In order to complete the question answering

The Questioning Hub should be able to

Aggregate Age Profile Answers as they arrive back to the Hub, ensuring that all responses are collected (either answers or rejections) and tracking the ones that have not yet returned.

### Feature 0-06: Export Answer

In order to maintain the aggregate answers

Question Manager should be able to 

Export the aggregated answers and sufficient meta data to make a meaningful interpretation of the answer.


### Feature 0-07: Close Question

In order to complete the question

The Question Manager should be able to

Close an active question.

