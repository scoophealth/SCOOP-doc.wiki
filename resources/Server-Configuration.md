### Assumptions

Server hardware:  Lenovo M92p i7-3770, 8GB RAM, 1TB HD, Win 7 Pro

### Procedure

1. Hold down F12-key to select boot device/setup.
1. Use GPartEd to resize Win 7 partition to 100GB.  Should leave about 800GB free contiguous space after Win 7 partition.
1. Install Ubuntu 12.04.3 AMD64 LTS Server into unused disk space
  1. For computer name choose scoophealth-0n where n is incremented for each new server
  1. Use scoopadmin for username
  1. Let Ubuntu automatically partition free disk space (but not entire disk)
  1. It should create 8GB swap partition and use the remainder for a single ext4 partition
  1. Initially use DHCP for network configuration
  1. Do not select automatic updates
  1. Include OpenSSH server during initial installation
  1. Reboot into Ubuntu and do 'sudo apt-get update' followed by 'sudo apt-get install'
1. Speed up ssh login on new server by appending 'UseDNS no' to the end of /etc/ssh/sshd_config and issuing the command 'sudo service ssh restart' 
1. Note the IP address of the new server and verify that it can be accessed via 'ssh scoopadmin@theipaddress'
1. Can now disconnect keyboard, mouse and monitor since server is accessible via the network using ssh. 
1. Add some basic packages using 'apt-get install':
  1. apt-get install git python-software-properties
1. Add Java 6 following procedure described at [http://www.webupd8.org/2012/11/oracle-sun-java-6-installer-available.html](http://www.webupd8.org/2012/11/oracle-sun-java-6-installer-available.html)
  1. sudo add-apt-repository ppa:webupd8team/java
  1. sudo apt-get update
  1. sudo apt-get install oracle-java6-installer
1. Add mongodb according to [http://docs.mongodb.org/manual/tutorial/install-mongodb-on-ubuntu/](http://docs.mongodb.org/manual/tutorial/install-mongodb-on-ubuntu/)
  1. sudo apt-key adv --keyserver hkp://keyserver.ubuntu.com:80 --recv 7F0CEB10
  1. echo 'deb http://downloads-distro.mongodb.org/repo/ubuntu-upstart dist 10gen' | sudo tee /etc/apt/sources.list.d/mongodb.list
  1. sudo apt-get update
  1. sudo apt-get install mongodb-10gen
1. Add ruby and rails according to [http://rvm.io/](http://rvm.io/)
  1. curl -L https://get.rvm.io | bash -s stable
  1. add 'source ~/.profile' as first line to ~/.bash_profile
  1. logout and login again or in the existing terminals refresh environment using 'source ~/.bash_profile'
  1. rvm requirements
  1. rvm install 1.9.3
  1. rvm use 1.9.3 --default
  1. rvm rubygems current
  1. gem install bundler
  1. gem install rails
