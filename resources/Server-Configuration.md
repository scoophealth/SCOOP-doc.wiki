This page outlines the installation procedure to be done on the SCOOP Endpoint hardware.

## Assumptions

Server hardware: Lenovo M92p i7-3770, 8GB RAM, 1TB HD, Win 7 Pro

## Procedure

Hold down F12-key to select boot device/setup.

Use GPartEd to resize Win 7 partition to 100GB. It should leave about 800GB free contiguous space after Win 7 partition.

**Install Ubuntu 12.04.3 AMD64 LTS Server into unused disk space**

* Name the computers scoop-crusher-0n where n is incremented for each new server
* Use "scoopadmin" for username
* Let Ubuntu automatically partition free disk space (but not entire disk)
* It should create 8GB swap partition and use the remainder for a single ext4 partition
* Initially use DHCP for network configuration
* Do not select automatic updates
* Include OpenSSH server during initial installation
* Reboot into Ubuntu and update with `sudo apt-get update` and then `sudo apt-get install`
* Speed up ssh login on new server by appending `UseDNS no` to the end of /etc/ssh/sshd_config and issuing the command `sudo service ssh restart` 
* Note the IP address of the new server and verify that it can be accessed via `ssh scoopadmin@theipaddress`

You can now disconnect keyboard, mouse and monitor since server is accessible via the network using ssh


**Add some basic packages using `apt-get install`**

`apt-get install git python-software-properties curl`

**Add Java 6 following procedure described at [http://www.webupd8.org/2012/11/oracle-sun-java-6-installer-available.html](http://www.webupd8.org/2012/11/oracle-sun-java-6-installer-available.html)**

    sudo add-apt-repository ppa:webupd8team/java
    sudo apt-get update
    sudo apt-get install oracle-java6-installer

**Add mongodb according to [http://docs.mongodb.org/manual/tutorial/install-mongodb-on-ubuntu/](http://docs.mongodb.org/manual/tutorial/install-mongodb-on-ubuntu/)**

    sudo apt-key adv --keyserver hkp://keyserver.ubuntu.com:80 --recv 7F0CEB10
    echo 'deb http://downloads-distro.mongodb.org/repo/ubuntu-upstart dist 10gen' | sudo tee /etc/apt/sources.list.d/mongodb.list
    sudo apt-get update
    sudo apt-get install mongodb-10gen

**Add ruby and rails according to [http://rvm.io/](http://rvm.io/)**

    #!/bin/bash
    cd $HOME
    # set up ruby and rails
    if [ ! -d ".rvm" ]
    then
      curl -L https://get.rvm.io | bash -s stable
      echo 'source ~/.profile' >> ~/.bash_profile
      source ~/.bash_profile
      rvm requirements
      rvm install 1.9.3
      rvm use 1.9.3 --default
      rvm rubygems current
      gem install bundler
      gem install rails
    fi

* `curl -L https://get.rvm.io | bash -s stable`
* Add `source ~/.profile` as first line to `~/.bash_profile`
* Logout and login again, or in the existing terminals refresh the environment using `source ~/.bash_profile`
* `rvm requirements`
* `rvm install 1.9.3`
* `rvm use 1.9.3 --default`
* `rvm rubygems current`
* `gem install bundler`
* `gem install rails`

**Install libraries needed by scoophealth software**
* `sudo apt-get --yes install libxslt-dev libxml2-dev`

**Install other useful packages**
* `sudo apt-get --yes install lynx-cur tshark screen script`

**Make sure /etc/resolv.conf points to a working DNS server**
* Use `sudo vi sudo vi /etc/resolvconf/resolv.conf.d/head` to add nameservers to /etc/resolv.conf for DNS lookups.  For instance, add the line `nameserver 142.104.6.1` to use UVic's main DNS server.

**Setup the endpoint (query-gateway)**

    #!/bin/bash
    cd $HOME
    #
    if [ -f ".bash_profile" ]
    then
      source ~/.bash_profile
    else
      exit
    fi
    #
    if [ ! -d endpoint ]
    then
      mkdir endpoint
    fi
    cd endpoint
    git clone git://github.com/scoophealth/query-gateway.git
    cd query-gateway
    bundle install
    bundle exec rake db:seed
    bundle exec rake test
    if [ ! -d tmp/pids ]
    then
      mkdir -p tmp/pids
    fi

**Setup the hub (query-composer)**

    #/bin/bash
    cd $HOME
    #
    if [ -f ".bash_profile" ]
    then
      source ~/.bash_profile
    else
      exit
    fi
    #
    if [ ! -d hub ]
       mkdir hub
    fi
    cd hub
    git clone git://github.com/scoophealth/query-composer.git
    cd query-composer
    bundle install
    bundle exec rake db:seed
    bundle exec rake test



