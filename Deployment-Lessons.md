This wiki page outlines the lessons learned when deploying to our first alpha site.

| Actors  | Pre-Deployment   |  Deployment      | Post-Deployment  |
| ------- | ---------------- | ---------------- | ---------------- |
| Lab     | Be sure to update Endpoint Oscar just before shipping to clinic and again before starting it up if changes have been made.  Was a problem for Bayswater since the installed version of Endpoint Oscar needed updates. | Update query-gateway if necessary when deployed.  Wasn't necessary for Bayswater but could be an issue if the endpoint is in transit for an extended period before deployment or we are making frequent code updates. | Lessons / Issues |
|      | Make sure that there is a root cronjob to restart autossh before deploying the server.  (Not a problem for Bayswater since I made sure there was.  Don't know whether the network has been sufficiently unstable that it was needed but it is there if needed.) | Lessons / Issues | Lessons / Issues |
| OSP     | Lessons / Issues | Lessons / Issues | Lessons / Issues |
| Clinic  | Lessons / Issues | Lessons / Issues | Lessons / Issues |

