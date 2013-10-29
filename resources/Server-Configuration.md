This page outlines the installation procedure to be done on the SCOOP Endpoint hardware.

## Assumptions

Server hardware: Lenovo M92p i7-3770, 8GB RAM, 1TB HD, Win 7 Pro

## Procedure

Hold down F12 key to select boot device/setup.

Use GPartEd to resize Win 7 partition to 100GB. It should leave about 800GB free contiguous space after Win 7 partition.

**Install Ubuntu 12.04.3 AMD64 LTS Server into unused disk space**

* Name the computer scoophealth-0n where n is incremented for each new server
* Use "scoopadmin" for username
* Let Ubuntu automatically partition free disk space (but not entire disk)
* It should create 8GB swap partition and use the remainder for a single ext4 partition
* Initially use DHCP for network configuration
* Do not select automatic updates
* Include OpenSSH server during initial installation
* Reboot into Ubuntu and update with `sudo apt-get update` and then `sudo apt-get upgrade`
* If ssh login is too slow, append `UseDNS no` to the end of /etc/ssh/sshd_config and issue the command `sudo service ssh restart` 
* Note the IP address of the new server and verify that it can be accessed via `ssh scoopadmin@theipaddress`
* Add a password to the root account.  Use `sudo su - root` to become root and set the root password with the `passwd` command.  This provides a second account with which the server can be accessed in the event that the scoopadmin account is inaccessible.

You can now disconnect keyboard, mouse and monitor since server is accessible via the network using ssh


**Add some basic packages using `apt-get install`**

`apt-get install git python-software-properties curl`

**Download Server Setup Scripts from scoophealth/devops**

`cd $HOME; git clone git://github.com/scoophealth/devops`

**Examine the script [https://github.com/scoophealth/devops/blob/master/Setup/setup-base.sh](https://github.com/scoophealth/devops/blob/master/Setup/setup-base.sh).** This script is intended to be ran on a fresh Ubuntu 12.04 install.  It does the following:

* Adds Java 6 following procedure described at [http://www.webupd8.org/2012/11/oracle-sun-java-6-installer-available.html](http://www.webupd8.org/2012/11/oracle-sun-java-6-installer-available.html)
* Adds mongodb according to [http://docs.mongodb.org/manual/tutorial/install-mongodb-on-ubuntu/](http://docs.mongodb.org/manual/tutorial/install-mongodb-on-ubuntu/)
* Adds ruby and rails according to [http://rvm.io/](http://rvm.io/)
* Installs libraries and packages needed by scoophealth software

**Execute devops/Setup/setup-base.sh**

Beware:  These scripts are very fragile since they make many assumptions about the deployment hardware and software.  If uncertain, use them merely as examples of what needs to be done.  At the time of this writing, the following command works:

`cd $HOME; ./devops/Setup/setup-base.sh 2>&1 | tee -a /tmp/setup-base.log`

It will be necessary to hit enter a couple of times, and to accept the Oracle Java 6 statement of usage.  These actions are required at the beginning of the install.  The script takes several minutes to execute.  After the setup script completes, check the logs for any error reports.  Since the script modifies the shell startup scripts for the scoopadmin account, make sure that `ssh localhost` logs into the scoopadmin account without any warnings or error messages before exiting the current shell.  After that check, it would be a good idea to reboot the server to ensure that all configuration changes work as expected.

**Install the endpoint (query-gateway) and hub (query-composer) packages**

`cd $HOME; ./devops/Setup/setup-scoophealth.sh`

**Install monit and configure autossh tunnels from endpoint to hub**

Prior to creating the autossh tunnels, the hub must be provided with the endpoint public key.  Create this key as follows:

*  sudo su - root
*  ssh-keygen -t rsa # enter carriage returns to all queries
*  scp -p .ssh/id_rsa.pub scoopadmin@scoophub.cs.uvic.ca:/tmp/endpoint_id_rsa.pub
*  ssh scoopadmin@scoophub.cs.uvic.ca
*  sudo su - autossh
*  Carefully check /tmp/endpoint_id_rsa.pub to ensure it is the right key.  If it is concatenate it to /home/autossh/.ssh/authorized_keys using `cat /tmp/endpoint_id_rsa.pub >> /home/autossh/.ssh/authorized_keys`.  Be very careful not to truncate the authorized_keys file leaving the endpoints unable to access the hub.  You might want to create a backup before modifying authorized_keys.
*  From the endpoint verify that root can log into the autossh account on the hub without a password.

Then proceed with:

`cd $HOME; ./devops/Setup/setup-tunnels.sh`

Executed without command-line arguments, setup-tunnels.sh will provide usage information.  Before executing the script, please examine it for errors.  Make sure that the gatewayID is unique.  Use the server hostname suffix.  For instance, if the hostname is scoophealth-04, then use '04' as the gatewayID.

**Setup OSCAR 12 with E2E support**

This script must be provided with the password for the Oscar MySQL database.  It runs unattended except for a prompt during the initial MySQL installation which asks for the root account password which should match the password passed to the script.

At this point, the script hasn't been extensively tested so use with caution.  It assumes a specific installation environment.  Over time it will be improved to prevent emergent failure modes.


    #!/bin/bash
    if [ -z "$1" ]
    then
      echo "Usage: setup-oscar.sh oscar_password"
      exit
    fi
    oscar_passwd=$1
    echo "Create Oscar database with password $oscar_passwd"
    #

    cd $HOME
    # install MySQL
    if [ ! -d /var/lib/mysql ]
    then
      sudo apt-get --yes install mysql-server libmysql-java
    fi
    # install Tomcat and Maven
    if [ ! -d /var/lib/tomcat6 ]
    then
      sudo apt-get --yes install tomcat6 maven git-core
      #
      # set up Tomcat's deployment environment
      # Do not indent body of HERE document!
      sudo bash -c "cat  >> /etc/environment" <<'EOF'
    JAVA_HOME="/usr/lib/jvm/java-6-oracle"
    CATALINA_HOME="/usr/share/tomcat6"
    CATALINA_BASE="/var/lib/tomcat6"
    ANT_HOME="/usr/share/ant"
    EOF
    #
    fi
    #
    source /etc/environment
    if [ -z "$CATALINA_BASE" ]
    then
      echo "Failed to configure CATALINA_HOME in /etc/environment.  Exiting..."
      exit
    fi
    sudo update-alternatives --config java
    sudo update-alternatives --config javac
    sudo update-alternatives --config javaws
    #
    # install Oscar
    if [ ! -d $HOME/emr ]
    then
      mkdir $HOME/emr
    fi
    cd $HOME/emr
    #
    # retrieve Oscar from github
    if [ ! -d ./oscar ]
    then
      git clone git://github.com/scoophealth/oscar.git
    fi
    if [ ! -d ./oscar ]
    then
      exit
    fi
    cd ./oscar
    git checkout scoop-deploy
    git pull
    #
    # build Oscar from source
    source /etc/environment
    export CATALINA_HOME
    mvn -Dmaven.test.skip=true verify
    sudo cp ./target/*.war $CATALINA_BASE/webapps/oscar12.war
    #
    # build oscar_documents from source
    cd $HOME/emr
    if [ ! -d ./oscar_documents ]
    then
      git clone git://oscarmcmaster.git.sourceforge.net/gitroot/oscarmcmaster/oscar_documents
    else
      cd ./oscar_documents
      git pull
    fi
    cd $HOME/emr
    if [ ! -d ./oscar_documents ]
    then
      exit
    fi
    cd ./oscar_documents
    mvn -Dmaven.test.skip=true clean package
    sudo cp ./target/*.war $CATALINA_BASE/webapps/OscarDocument.war
    #
    # create oscar database
    cd $HOME/emr/oscar/database/mysql
    export PASSWORD=$oscar_passwd
    ./createdatabase_bc.sh root $PASSWORD oscar_12_1
    #
    cd $HOME
    source /etc/environment
    if [ ! -f $CATALINA_HOME/oscar12.properties ]
    then
      if [ ! -f ./oscar-env-bc-subs.txt ]
      then
        echo "ERROR: sedscript is missing!"
        exit
      fi
      sed -f ./oscar-env-bc-subs.txt < $HOME/emr/oscar/src/main/resources/oscar_mcmaster.properties > /tmp/oscar12.properties
      echo "ModuleNames=E2E" >> /tmp/oscar12.properties
      echo "E2E_URL = http://localhost:3001/records/create" >> /tmp/oscar12.properties
      echo "drugref_url=http://localhost:8080/drugref/DrugrefService" >> /tmp/oscar12.properties
      sed --in-place "s/db_password=xxxx/db_password=$oscar_passwd/" /tmp/oscar12.properties
      sudo cp /tmp/oscar12.properties $CATALINA_HOME/
    fi
    if [ ! -f /etc/default/tomcat6 ]
    then
      echo "Tomcat6 is not installed!"
      exit
    fi
    sudo sed --in-place 's/JAVA_OPTS.*/JAVA_OPTS="-Djava.awt.headless=true -Xmx1024m -Xms1024m -XX:MaxPermSize=512m -server"/' /etc/default/tomcat6
    #
    # tweak MySQL server
    cd $HOME/emr/oscar/database/mysql
    java -cp .:$HOME/emr/oscar/local_repo/mysql/mysql-connector-java/3.0.11/mysql-connector-java-3.0.11.jar importCasemgmt $CATALINA_HOME/oscar12.properties
    #
    mysql -uroot -p$oscar_passwd -e 'insert into issue (code,description,role,update_date,sortOrderId) select icd9.icd9, icd9.description, "doctor", now(), '0' from icd9;' oscar_12_1
    #
    # import and update drugref
    cd $HOME/emr
    wget http://drugref2.googlecode.com/files/drugref.war
    sudo mv drugref.war $CATALINA_BASE/webapps/drugref.war
    #
    # Do not indent body of HERE document!
    sudo bash -c "cat  >> $CATALINA_HOME/drugref.properties" <<'EOF'
    db_user=root
    db_password=xxxx
    db_url=jdbc:mysql://127.0.0.1:3306/drugref
    db_driver=com.mysql.jdbc.Driver
    EOF
    #
    sudo sed --in-place "s/db_password=xxxx/db_password=$oscar_passwd/" $CATALINA_HOME/drugref.properties
    #
    # create a new database to hold the drugref.
    mysql -uroot -p$oscar_passwd -e "CREATE DATABASE drugref;"
    #
    # To apply all the changes to the Tomcat server, we need to restart it
    sudo /etc/init.d/tomcat6 restart
    #
    echo "loading drugref database..."
    echo "This takes 15 minutes to 1 hour"
    lynx http://localhost:8080/drugref/Update.jsp


