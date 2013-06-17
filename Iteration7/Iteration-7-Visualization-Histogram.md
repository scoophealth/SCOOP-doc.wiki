# Visualization Requirements: Frequency of Drug Classes Prescribed

## Purpose / Preamble

This document captures the visualization requirements for a histogram plot in the Hub (HQuery).

For these requirements, we will re-use the question from [IT2](Iteration-2.md). In IT2, we generated a text report on most frequent classes of medications. In this sprint, we will develop a graphical visualization for the same query.

## Visualization Requirements

- A histogram plot showing ranked order of most common items.
- Ability to set an arbitrary number of elements
- Can choose most frequent or least frequent
- Can choose to visualize vertical or horizontal histogram (depends on data needs)
- Can export the image.
- Displays labels for each category


### Visualization Features

#### Feature: Display Histogram

    In order to assess the most common prescribed classes of medications
    The Network Question Manager should be able to 
    Select an HQuery visualization to display the results of the  
    frequent prescribing query as a horizontal histogram that  
    shows the top 20 classes of medications by prescription frequency.    

![Histogram](images/it6-histogram-medsfrequency.png "Histogram")



#### Feature: Export Histogram

    In order to share findings visually with colleagues
    The Network Question Manager should be able to 
    Export an image of the histogram visualization.

 
 

## Out of Scope



### Data / Notes


[The Use of Medicines in the United States: Review of 2010](http://www.imshealth.com/deployedfiles/imshealth/Global/Content/IMS%20Institute/Static%20File/IHII_UseOfMed_report.pdf)


Based on Appendix 2

| FirstHeader   |  SecondHeader |
| :-----------: | :-----------: |  
|Lipid Regulators|2634|
|Antidepressants|2503|
|Narcotic Analgesics|2233|
|Beta Blockers (Plain & Combo)|2015|
|Ace Inhibitors|1787|
|Antidiabetes|1750|
|Respiratory Agents|1633|
|Anti-Ulcerants|1511|
|Diuretics|1410|
|Anti-Epileptics|1217|
|Tranquilizers|1088|
|Thyroid Preps|1070|
|Calcium Antagonists (Plain & Combo)|965|
|Antirheumatics|945|
|Hormonal Contraceptives|933|
|Angiotensin II|803|
|Penicillins|780|
|Macrolides & Similar Type|753|
|Vitamins & Minerals|600|
|Hypnotics & Sedatives|562|

<!--
Lipid Regulators,2634
Antidepressants,2503
Narcotic Analgesics,2233
Beta Blockers (Plain & Combo),2015
Ace Inhibitors,1787
Antidiabetes,1750
Respiratory Agents,1633
Anti-Ulcerants,1511
Diuretics,1410
Anti-Epileptics,1217
Tranquilizers,1088
Thyroid Preps,1070
Calcium Antagonists (Plain & Combo),965
Antirheumatics,945
Hormonal Contraceptives,933
Angiotensin II,803
Penicillins,780
Macrolides & Similar Type,753
Vitamins & Minerals,600
Hypnotics & Sedatives,562
-->