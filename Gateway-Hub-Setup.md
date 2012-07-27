Installation Log
==============================================================
Environment
--------------------------------------------------------------
Installed VirtualBox 4.1.18-78361
Set Virtual Machine to 2GB RAM, 200GB HD (VDMK format)
Installed Ubuntu 10.04.4 LTS x64 Desktop
	(User: mirth	PW: mirthtest)

Infrastructure Installation
--------------------------------------------------------------
Oracle Java 6

Note: We want to have the Java JDK released by Oracle, not the OpenJDK version.

`cd ~`

`wget https://github.com/flexiondotorg/oab-java6/raw/master/oab-java.sh -O oab-java6.sh`

`chmod +x oab-java6.sh`

`sudo ./oab-java6.sh`

`sudo apt-get update && sudo apt-get install sun-java6-jdk`


Mirth
--------------------------------------------------------------
Install Mirth Connect v2.2.1.5861. (As of 7/24/2012). This is available for download from 

http://www.mirthcorp.com/community/downloads

Select the Installer one under the Linux table. Alternatively, you may do the following:

`cd ~`

`wget http://downloads.mirthcorp.com/connect/2.2.1.5861.b1248/mirthconnect-2.2.1.5861.b1248-unix.tar.gz`

`tar -xzvf mirthconnect-2.2.1.5861.b1248-unix.tar.gz`

`cd Mirth\ Connect`

`./mcservice start`

Connect to http://localhost:8080 to start the Java Applet.

------

Click on Edit Transformer to add Source Transformations

------

Double click on Mapper to select and change it to JavaScript

~~~~~~

Dependencies
	Ruby 1.9.2
	Rails 3.1?
	MongoDB 1.8.1+



Ruby Install
--------------------------------------------------------------
`bash -s stable < <(curl -s https://raw.github.com/wayneeseguin/rvm/master/binscripts/rvm-installer )`

`echo '[[ -s "$HOME/.rvm/scripts/rvm" ]] && . "$HOME/.rvm/scripts/rvm" # Load RVM function' >> ~/.bashrc`

`source ~/.bashrc`

`rvm requirements`

`sudo apt-get install build-essential openssl libreadline6 libreadline6-dev curl git-core zlib1g zlib1g-dev libssl-dev libyaml-dev libsqlite3-dev sqlite3 libxml2-dev libxslt-dev autoconf libc6-dev ncurses-dev automake libtool bison subversion`

`rvm install 1.9.2`

`rvm use 1.9.2`

`gem install bundler`

`gem install rails -v 3.2.6`

MongoDB

sudo -i

echo "deb http://downloads-distro.mongodb.org/repo/ubuntu-upstart dist 10gen" >> /etc/apt/sources.list

exit

sudo apt-key adv --keyserver keyserver.ubuntu.com --recv 7F0CEB10

sudo apt-get update

sudo apt-get install mongodb-10gen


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