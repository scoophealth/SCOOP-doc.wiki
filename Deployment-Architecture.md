This wiki page is meant to describe the architecture of a SCOOP initial deployment, covering the hardware and software requirements, hardware configuration, and any decisions made along the way.

## Assumptions
1. OSCAR is locally installed in the test clinics
2. OSCAR version 12.1 in all clinics with our SCOOP extensions
3. We will provide hardware for end points to the test clinics
4. OSP will be available to install end-point.
5. We will connect to the clinic's backup system, not the live EMR.
6. OSCAR version 12.1 will be available on the backup system.
7. The SCOOP export to end-point will not interfere with clinic performance or backup.
8. The SCOOP export will occur after the backup is completed.

## Data Flow Model

## Deployment Model

## Hardware Requirements

Given that the query-gateway software performs well in a virtual machine with 1 CPU, 1024GB RAM and a 20GB virtual disk, any business class desktop or rack mount server currently available will do.  It is crucial that the server be Linux compatible and that installing Linux not void the warranty.  Also, the availability of hardware support (preferably onsite) for an extended period is required.  Moreover, the query-gateway server should be sufficiently powerful that it can be re-purposed for use in the lab after it returns from the clinic.

## Hardware Configuration

Networking (how is it connected to the EMR and hub, etc)

The server must have at least one ethernet port.  Wireless connections should not be used for security and reliability reasons.

## Software Requirements

Need to decide whether OSCAR exports all E2E records, differentials from previous export, etc.
If the later need mechanism for gateway to initiate a complete export in the event that all
records have to be dropped in the gateway.

The query-gateway will update mongodb records on a patient by patient basis rather than deleting the entire database and refreshing it as we have done in the past.

The current software can handle OSCAR posting E2E patient records directly to the query-gateway via the network.  Alternately, OSCAR can generate E2E patient record files that can be transferred to the query-gateway from the filesystem.  To facilitate direct posting via the network, the query-gateway will need to support http on the local network even though it uses https for all external access.  To pass the files to the query-gateway from a filesystem accessible to OSCAR, a Unix shell script using ssh would suffice and would be secure.


Security, fault tolerance, etc

## Software Configuration

How the software parts interact with each other, scheduling, etc

Firewall configuration and security related to posting records to and deleting records in the mongodb needs to be determined.  If a non-secured version of the server runs within the firewall for communication with OSCAR, it must operate on ports that are blocked by the firewall.   Only the secured server should be accessible via https through the firewall.

## Architecture Decisions

Decisions, scoping, etc