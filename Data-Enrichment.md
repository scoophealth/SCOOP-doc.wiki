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

Here, the EMR would export the ATC data within the E2E export. Given that the E2E specification allows this (and it does), then only minor gateway changes would be required. Of course, both the DIN and ATC has to be stored in the gateway database, but emitting ATC categories is not difficult.

Advantages

* Minimal changes to the Gateway and Hub. The data enrichment step is reduced into merely adding more data into the E2E document which is easy to do.

Disadvantages

* We are in effect changing the E2E output, or on the worst case breaking the specification. This also will provide some problems when we expand to different types of EMRs and not just OSCAR, because we won't be guaranteed that the new EMR system will already be using DIN and ATC at the same time.


**2 - End Point**

Here, the Endpoint would have to be modified to have the ability to map DIN to ATC. This can be done passively or actively.

1. Passive - With every record entering the gateway, it would have to read each DIN, look up the ATC and store both into the DB. This may have scalability issues with a large enough data set.
2. Active - With every query, the DIN to ATC lookup would be done only when a query requires that information. It will however slow down the response time of the query result.

Advantages

* We do not need to touch the IT1 E2E exporter from the EMR. We know we have an exporter that works, so we can remain confident that it continues to work if there are no changes.

Disadvantages

* The workload on the gateway increases with either method.
* Passively mapping can create excessive computation and storage (you'd be calculating and storing the ATC in parallel with the DIN), while actively mapping when the query is running will slow down the time to return the query result back to the hub.


**3 - Hub**

Here, the Hub could (at the UI level) allow for the Question Encoder to pick classes, etc. When the question is submitted, it could translate the categories/classes into specific codes to search for. All opioids get listed by DIN, for example. The endpoint is unaware of the coding schemes.

Advantages

* Endpoint does not need to know about the coding schemes. It only has to return them.

Disadvantages

* The queries end up being a list of coded elements (i.e. the hub breaks down the class).
* It may be difficult to answer questions like which ATC classes are most prevalent.

**4 - Researcher**

Here, the researcher would have to perform the DIN to ATC mapping in some form. There are 2 main ways to go about this:

1. The user would write a custom query that would categorize the DIN information from the output, where the user would write out an explicit list of DINs and what ATC categories they fell into.
2. The user would simply get a count of all the existing DINs and how many times they show up. The user would then manually (or automated) do the mapping from DIN to ATC to get the answer.

Advantages

* IT1's design already supports this functionality. Only the query needs to be changed.

Disadvantages

* This puts a very heavy load on the user - either they write up a very large query to handle this or there would need to be something to allow the DIN to ATC mapping occur after the DIN list is retrieved.
* If the system is just outputting a list of DIN and their frequency, this may provide more information than we would like - we want to know what are the most frequent categories, not the drugs that make up the most frequent categories.

###External Data Sources



###Advantages & Drawbacks

##Design Decision

##Notes
