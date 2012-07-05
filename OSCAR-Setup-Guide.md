-
# Preface
-
This setup guide creates an Ubuntu 10.04.4 LTS Virtual Machine with the latest development snapshot of OSCAR. Although this installation procedure uses the Eclipse IDE, it may also be done in an alternative IDE or completely from command line. This guide references the 4.2.5 and 4.2.7 pages of the oscarmanual and follows the installation instructions given on those pages relatively closely. Although you should not need those guides when following this, they do contain screenshots that may be useful to you during the installation process.

In order to be successful with this guide, it is assumed that you are comfortable working with Linux, the command line, and text editor. Any text that appears inside a lightly colored box is a command that needs to be executed in the terminal. Remember that although copy is Ctrl+C, to paste in the terminal (at least for Ubuntu) you need to do Shift+Ctrl+V in order to paste.

# Environment Setup
-
Download and install VirtualBox 4.1.18-78361 from [virtualbox.org](https://www.virtualbox.org/wiki/Downloads)

Create a new Virtual Machine and set Virtual Machine to 2GB RAM, 200GB HD.
* Select the VDMK format if you think you may transfer this VM to VMWare down the road. Otherwise the VDI format works as well.

Download and install the Ubuntu 10.04.4 LTS x64 Desktop Operating System.
* You can get the iso from [releases.ubuntu.com/lucid/](http://releases.ubuntu.com/lucid/ubuntu-10.04.4-desktop-amd64.iso). Select the ubuntu-10.04.4-desktop-amd64.iso image from their site.

# OSCAR
-
Go to [oscarmanual.org](http://www.oscarmanual.org/) and click on "OSCAR EMR version 12".

Under "Table of Content", Click on "4.0 Developers Only"

Click on "4.2 Installation 11/12"

Under "Title", Click on "4.2.7 Building Oscar 12 from Source"

Direct Link:	[http://www.oscarmanual.org/oscar_emr_12/developers/installation/basic-manual-oscar-install](http://www.oscarmanual.org/oscar_emr_12/developers/installation/basic-manual-oscar-install)

# Infrastructure Installation
-
Since OSCAR and Tomcat are built on Java, we require the Java JDK.

_* Note: We want to have the Java JDK released by Oracle, not the OpenJDK version. However, in order to avoid dependency issues, we will first install Java OpenJDK, and then later transfer over to the Java Oracle JDK._

`sudo apt-get install openjdk-6-jdk`

[MySQL](http://www.mysql.com/) is used to store OSCAR's specific CMS data, profiles, and other information. You will be asked to create a password for the database. If you use symbols "#,!, &,*, (, ), / , \ and $" in this password (eg p&ss), make sure you escape them later when reentering the password (p\&ss).

`sudo apt-get install mysql-server libmysql-java`

OSCAR's web interface depends on [Tomcat](http://tomcat.apache.org/), the compilation of OSCAR is managed by [Maven](http://maven.apache.org/), and OSCAR's version control system is done through [Git](https://github.com/).

`sudo apt-get install tomcat6`

`sudo apt-get install maven2`

`sudo apt-get install git-core git-gui`

If you wish to use the Eclipse IDE, do the following optional command.

_Optional:_ `sudo apt-get install eclipse`

Afterwards, restart your Virtual Machine

`sudo shutdown -r now`

# Configuring Packages
-
For OSCAR to work correctly, we need to set a few environment variables.

_Note: 'vi' is a classic unix editor. If you don't like using that, you may use alternatives such as 'nano' if you are in a terminal environment, or 'gedit' if you are using a GUI. If using an alternative editor, replace 'vi' with your alternate text editor in the commands._

`sudo vi /etc/profile`

Append the following lines to the file:

> JAVA_HOME="/usr/lib/jvm/java-6-openjdk"

> CATALINA_HOME="/usr/share/tomcat6"

> CATALINA_BASE="/var/lib/tomcat6"

> ANT_HOME="/usr/share/ant"

> export JAVA_HOME CATALINA_HOME CATALINA_BASE ANT_HOME

Afterwards, to update your current terminal session with these new environment variables, have it reread that file with source.

`source /etc/profile`

At this point, we swap over to 4.2.5 IDE Install of OSCAR

Direct Link:	[http://www.oscarmanual.org/oscar_emr_12/developers/installation/ide-install-of-oscar](http://www.oscarmanual.org/oscar_emr_12/developers/installation/ide-install-of-oscar)

Since we want to eventually engage with the development of OSCAR, we need to register on Gerrit. Gerrit is the main web based code review system used by the developers of OSCAR.

Direct Link:	[https://source.oscartools.org:8080/](https://source.oscartools.org:8080/)

Go ahead and make an account on the site. If you encounter an untrusted certificate warning, it is normal because their certificate is self signed.

Create or Use an existing SSH key. If you have an SSH key already, just copy and paste the contents of your id_rsa.pub into their field and click add.

If you do not have an SSH key, you will need to generate a key pair. This can be done in command line.

`ssh-keygen -t rsa`

> Generating public/private rsa key pair.

> Enter file in which to save the key (/home/user/.ssh/id_rsa): 

> Enter passphrase (empty for no passphrase): 

> Enter same passphrase again: 

> Your identification has been saved in /home/user/.ssh/id_rsa.

> Your public key has been saved in /home/user/.ssh/id_rsa.pub.

Now copy and paste the contents of your id_rsa.pub into their field and click add.

# Configure Eclipse
-
Eclipse by default does not have Git support. We need to get a plugin called EGit installed into Eclipse for it to have access to the OSCAR repository.

Open Eclipse and click on Help > Install New Software...

Add in `http://download.eclipse.org/egit/updates` in the "Work with:" field

Select Eclipse Git Team Provider, hit next twice, then accept the license agreements

Hit finish to install EGit to Eclipse and restart it

Click Window > Preferences > Team > Git > Configuration

Click Add entry… and add in your user.email from your Git settings

Click Add entry… and add in your user.name from your Git settings

# Import OSCAR into Eclipse
-
Click File > Import… > Projects from Git, then next

Select URI then next

Use `ssh://xxxx@source.oscartools.org:29418/oscar` where xxxx is your gerrit username

To be continued...

