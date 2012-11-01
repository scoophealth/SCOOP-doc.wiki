This wiki page is meant to be a list of things we would like to do if given the time and resources to implement. Please add any thoughts that are desirable to the following list.

## Desirable Features

* Currently our queries are hand written in javascript. We would eventually like to have the same query be possible and editable through hQuery's GUI tools.
* We would like to investigate data quality on multiple fronts. This thought was provoked during Iteration 2 in regards to the DIN to ATC mapping.
* We want to eventually have OSCAR's E2E Exporter also support being a RESTful web service. Granted there are security implications tied to this, but it would allow for nearly full automation for the export process. As of Iteration 2, exporting still requires intervention from a SCOOP engineer.
* The export process currently involves wiping out the existing data within the Gateway and doing a full batch dump of patient data from the EMR to the Gateway. Although this may suffice for now, when we approach large datasets (say 15000 patients per practice) this will become very inefficient. We would like to change from a batch export to an iterative/differential export scheme in order to increase performance and reduce resource usage.
