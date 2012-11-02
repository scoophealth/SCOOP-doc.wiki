This wiki page covers the outline of how the system and components for SCOOP Iteration 3 will be tested. This component and system testing is in addition to any unit tests authored during the development process.

As a prerequisite we'll need to create an Oracle. This can be accomplished by loading the test data in a database, then characterizing it by a set of metrics. For example, how many males? how many females? how many instances of certain medication codes? etc. 

OSCAR Component Testing
-------------
1. Load the OSCAR database with the test data
2. Export E2E documents - the new feature
3. Manually compare the exported documents with the reference document and verify that there are no errors in the document.
4. Validate the structure of the E2E documents - using XSD and schematron (may need some code writing)
5. Validate the content of the E2E documents - write some custom XML processing software to compare the XML files to the known metrics generated from the Oracle.

hQuery Import Component Testing
--------------
1. Create a set of 10,000 test E2E documents from the test data
2. Manually load the E2E documents into hQuery gateway
3. Run queries in MongoDB to compare the data with the overall known metrics from the Oracle

Overall System Integration Testing
---------------
1. Set up Mirth, load test dataset in OSCAR db, and run the scenario from start to finish
2. Run queries in the hQuery composer to verify the known metrics from the Oracle.

Overall System Performance Testing
---------------
Time the scenario from start to finish with 10,000 individuals. Consider testing with larger test datasets.