
## Overview

This document outlines how to configure SCOOP components to run on a single workstation. This is the goal of Iteration0. Principles of how the components work together may then be extrapolated and applied to different deployment architectures.

[[images/architecture/IT0-Deployment.png]]

All components have a web deployment platform. OSCAR runs on the Apache Tomcat web server. Mirth has the Jetty web server embedded. And the Rails based components - Mirth Rest Adaptor, Query Gateway, and Query Hub - are deployed locally on the WEBrick server (the web server bundled with rails for testing).

## Oscar
  We deployed the [[OSCAR 12 Release | http://sourceforge.net/projects/oscarmcmaster/files/Oscar%20McMaster%20Manual%20Install/12/oscar_mcmaster_12_release.tar.gz]] available on sourceforge. We followed deployment instructions very close to those described in the [[OSCAR Setup Guide | OSCAR-Setup-Guide]]. Note that these differ from the official setup instructions due to the use of the commercial OracleJDK v6u33. The requirement is due to OSCAR's incomabibility with OpenJDK v6 for a few features.

  Because Mirth accesses the OSCAR MySQL database directly, it is only essential to have the database layer of OSCAR deployed in order for this prototype to be successful.

  A set of anonymized demographics for 10,000 patients was developed to test this iteration. This is available in [[CSV format | /Iteration0/files/clinic1.csv]]. Place the file in the location of the OSCAR database (For MacOSX, this location is `/usr/local/mysql/data/oscar12/`. It can be loaded directly into the database using the MySQL command-line client and issuing the following statement `LOAD DATA INFILE 'clinic1.csv' INTO TABLE demographic FIELDS TERMINATED BY ',' LINES TERMINATED BY '\r' (hin, year_of_birth, month_of_birth, date_of_birth, sex, first_name, last_name);`.

## Mirth
  We used Mirth Connect v2.2.1.5861. At the time (June 2012) this is available from the main [[Mirth download page|http://www.mirthcorp.com/community/downloads]]. Once downloaded and unpacked, a mirth service is started on the command-line by navigating to the `Mirth Connect` directory and issuing the statement `./mcservice start`. Respectively the Mirth service may be shutdown by issuing the comment `./mcservice stop`.

  In a web browser, launch the Mirth Connect admin interface from [[http://localhost:8080/]] and log in. The default username and password are both *admin*.

  There are two channels used. They are run in close sequence. First all the records are removed from the query gateway mongodb by the *Purge Records in hQuery Gateway* channel. Immediately following - a record for each patient from OSCAR is loaded into the query-gateway mongodb by the *Load hQuery Gateway Database* channel.

  [[/Iteration0/images/configuration/mc-channels.jpg]]

### Channel - Purge Records in hQuery Gateway
Description

### Channel - Load hQuery Gateway Database
Description
  
### Channel Exports
  For reference, the export file from each channel is available for download:
  * [[Purge Records in hQuery Gateway.xml|/Iteration0/files/Purge%20Records%20in%20hQuery%20Gateway.xml]]
  * [[Load hQuery Gateway Database.xml| /Iteration0/files/Load%20hQuery%20Gateway%20Database.xml]]

## Mirth Rest Adapter
  * due to the way that mirth implements rest ws (can't name multipart form parame	ters)
  * version in github
  * get it
  * update rest url before deployment

## Query Gateway
  * version in github - not likely to be merged back into develop or master branch
  * follow instructions on git hub


## Query Hub
  * version in github
  * update reference to health data standards libary
  * follow instructions on github

##  Advanced - Deployment to UBC / Heroku

