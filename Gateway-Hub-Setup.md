Written by Jeremy Ho. Last edited: 7/27/2012

This setup guide creates an Ubuntu 10.04.4 LTS Virtual Machine with either the SCOOP Gateway components or SCOOP Hub components. Although this guide is designed to help a user quickly get the SCOOP machines set up, this is by no means the only way to install the components.

In order to be successful with this guide, it is assumed that you are comfortable working with Linux, the command line, and text editor. Any text that appears inside a lightly colored box is a command that needs to be executed in the terminal. Remember that although copy is Ctrl+C, to paste in the terminal (at least for Ubuntu) you need to do Shift+Ctrl+V in order to paste. Anything that is in italics is an installation related note, and anything that is in an indented bullet is a comment.

# Environment Setup

Download and install VirtualBox 4.1.18-78361 from [virtualbox.org](https://www.virtualbox.org/wiki/Downloads)

Create a new Virtual Machine and set Virtual Machine to 2GB RAM, 200GB HD.
* Select the VDMK format if you think you may transfer this VM to VMWare down the road. Otherwise the VDI format works as well.

Download and install the Ubuntu 10.04.4 LTS x64 Desktop Operating System.
* You can get the iso from [releases.ubuntu.com/lucid/](http://releases.ubuntu.com/lucid/ubuntu-10.04.4-desktop-amd64.iso). Select the ubuntu-10.04.4-desktop-amd64.iso image from their site.

# Infrastructure Installation

These instructions apply for both the SCOOP Gateway and SCOOP Hub machine installations. These prerequisite components must be installed before installing the specific components of SCOOP.

### Oracle Java 6

_Note: We want to have the Java JDK released by Oracle, not the OpenJDK version._

`cd ~`

`wget https://github.com/flexiondotorg/oab-java6/raw/master/oab-java.sh -O oab-java6.sh`

`chmod +x oab-java6.sh`

`sudo ./oab-java6.sh`

`sudo apt-get update && sudo apt-get install sun-java6-jdk`

## Supporting Packages

Since the SCOOP components depend on Ruby, Rails, and MongoDB, we will need to make sure they are properly installed as well as their subcomponents. Specifically, the following lists the requirements needed for hQuery to run properly. Also note that should you wish to have multiple terminal windows to maintain the multiple running components of hQuery, it would not be a bad idea to consider using Screen for that purpose. You can install screen with the following command:

`sudo apt-get install screen`

**SCOOP Dependencies**
* Ruby 1.9.2
* Rails 3.1
* MongoDB 1.8.1+

### Ruby Install

The following instructions offer the least painful method of rapidly getting an installation of Ruby and Rails installed.

`bash -s stable < <(curl -s https://raw.github.com/wayneeseguin/rvm/master/binscripts/rvm-installer )`

`echo '[[ -s "$HOME/.rvm/scripts/rvm" ]] && . "$HOME/.rvm/scripts/rvm" # Load RVM function' >> ~/.bashrc`

Update the Terminal environment

`source ~/.bashrc`

Then to check for Ruby requirements, the following command will let you know which packages are needed.

`rvm requirements`

The following command below is an example of the packages that may be need to be installed. Make sure you look through your own requirements and install those.

`sudo apt-get install build-essential openssl libreadline6 libreadline6-dev curl git-core zlib1g zlib1g-dev libssl-dev libyaml-dev libsqlite3-dev sqlite3 libxml2-dev libxslt-dev autoconf libc6-dev ncurses-dev automake libtool bison subversion`

We want Ruby version 1.9.2 so the following installs that.

`rvm install 1.9.2`

`rvm use 1.9.2`

We also need a packager for Ruby to run some things.

`gem install bundler`

Lastly, we require Rails to run some of the server instances.

`gem install rails -v 3.2.6`

### MongoDB Install

_Note: If you are installing for the SCOOP Hub, you may skip this section_

The SCOOP components use MongoDB to store the data. In order to install this, we must let Ubuntu know of another repository by inserting a line into the sources.list file. You will need root rights for this.

`sudo -i`

`echo "deb http://downloads-distro.mongodb.org/repo/ubuntu-upstart dist 10gen" >> /etc/apt/sources.list`

`exit`

Afterwards, you will need to let Ubuntu know of the repository's key.

`sudo apt-key adv --keyserver keyserver.ubuntu.com --recv 7F0CEB10`

Update Ubuntu's repository to also pick up the new repository data, and then install the latest version of MongoDB.

`sudo apt-get update`

`sudo apt-get install mongodb-10gen`

### Mirth Install

_Note: If you are installing the SCOOP Hub, you may skip this section_

Install Mirth Connect v2.2.1.5861. (As of 7/24/2012). This is available for download from 

http://www.mirthcorp.com/community/downloads

Select the Installer entry under the Linux table. Alternatively, you may do the following to download directly:

`cd ~`

`wget http://downloads.mirthcorp.com/connect/2.2.1.5861.b1248/mirthconnect-2.2.1.5861.b1248-unix.tar.gz`

Afterwards, extract Mirth Connect, go into the Mirth Connect directory, and start its service. It will bind to port 8080.

`tar -xzvf mirthconnect-2.2.1.5861.b1248-unix.tar.gz`

`cd Mirth\ Connect`

`./mcservice start`

Connect to http://localhost:8080 to start the Java Applet.

Configuration instructions for Mirth may be found by going to [IT0 Configuration](https://github.com/scoophealth/SCOOP-doc/wiki/Iteration0-Configuration) or to the respective Iteration Configuration you want to implement.





Query Gateway

`git clone -b feature-scoop-it0 git://github.com/scoophealth/query-gateway.git`

bundle install
bundle exec rake db:seed

mkdir -p tmp/pids

bundle exec script/delayed_job start
bundle exec rails server -p 3001

Mirth Rest Adapter

cd ~

`git clone git://github.com/scoophealth/mirth-rest-adapter.git`

cd mirth-rest-adapter

vi ~/mirth-rest-adapter/app/controllers/records_controller.rb

Update this line:

url = URI.parse('http://localhost:3001/records/create')

bundle install

bundle exec rails server -p 3000



OSCAR Mysql stuff

sudo cp /etc/mysql/my.cnf /etc/mysql/my.cnf.bak

vi /etc/mysql/my.cnf

Comment out this line:

bind-address = 127.0.0.1

sudo /etc/init.d/mysql restart

Log into mysql database and do the following:

grant all privileges on *.* to mirth@192.168.56.102 identified by "oscardb";

flush privileges;