
## Overview

This document outlines how to configure SCOOP components to run on a single workstation. This is the goal of Iteration0. Principles of how the components work together may then be extrapolated and applied to different deployment architectures.

[[images/architecture/IT0-Deployment.png]]

## Oscar
We deployed the [[OSCAR 12 Release | http://sourceforge.net/projects/oscarmcmaster/files/Oscar%20McMaster%20Manual%20Install/12/oscar_mcmaster_12_release.tar.gz]] available on sourceforge. We followed deployment instructions very close to those described in the [[OSCAR Setup Guide | OSCAR-Setup-Guide]]. Note that these differ from the official setup instructions due to the use of the commercial Java JDK. The requirement is due to incomabibility with OpenJDK for a few OSCAR features.

Because Mirth accesses the OSCAR MySQL database directly, it is only essential to have the database layer of OSCAR deployed in order for this prototype to be successful.

A set of anonymized demographics for 10,000 patients was developed to test this iteration. This is available in [[CSV format | /files/clinic1.csv]]. Place the file in the location of the OSCAR database (For MacOSX, this location is `/usr/local/mysql/data/oscar12/`. It can be loaded directly into the database using the MySQL command-line client and issuing the following statement `LOAD DATA INFILE 'clinic1.csv' INTO TABLE demographic FIELDS TERMINATED BY ',' LINES TERMINATED BY '\r' (hin, year_of_birth, month_of_birth, date_of_birth, sex, first_name, last_name);`.

## Mirth
  * install / running
  * Channel 1 - reset datastore in the gateway
  * Channel 2 - populate datastore in the gateway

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

