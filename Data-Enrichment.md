Adding new and supplemental data to existing data is encountered very often throughout the course of software development. Enrichment of existing data sources is a value adding process, where external data from multiple sources is added to existing data to enhance its quality. The end result is that it will provide more data for the users. In order to do that however, one must consider the how, when, and where the data enrichment will occur within the system's data flow. These considerations an decisions can significantly impact the data quality and perhaps integrity of the final data.

##Design Considerations

During the course of Iteration 2, there was the key question of how to add supplemental data to an incoming source. In this case, we wanted to add ATC class codes to the drug information found within each patient record. From Iteration 1, we already had drug codes coming through the E2E documents in the form of DIN, or Drug Identification Numbers. Although that was enough to answer the polypharmacy question in IT1, it is not enough data to answer the medication classes question posed in Iteration 2. The ATC codes, or Anatomical Therapeutic Chemical Classification System, would have enough resolution to not only specify what drug substance, but what its drug class it was.

Since the E2E document did not come with ATC codes, we would have to find a method of adding that type of data into the record to satisfy IT2. The question becomes where in the data flow do we supplement it with ATC codes, how would bring in this new external data, and which would be the best option to do given the current constraints of maintaining privacy as well as keeping the resources we use open source.

###Where to Enrich

After some discussion in the scoophealth mailing list, in terms of where in the pipeline to add the ATC data into the patient records, there were 4 major options to consider:

1. Add at the EMR
2. Add at the End Point
3. Add at the Hub
4. Add at the Researcher

These four options each have their advantages and disadvantages outlined below.

**1 - EMR**

**2 - End Point**

**3 - Hub**

**4 - Researcher**

###External Data Sources

###Advantages & Drawbacks

##Design Decision

##Notes
