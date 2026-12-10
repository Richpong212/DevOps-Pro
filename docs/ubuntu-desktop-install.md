# Installing Ubuntu on the vmware

Go to Ubuntu site `https://ubuntu.com/download/desktop`

Now we can download the ubuntu desktop for our vmware
select the type that fit your machine.

I will select the `Intel or AMD 64-bit architecture` because that fits my mac. I am using amd

Now we will let the download do it job. It going to take a while to download.

after the download we will see the downloaded iso image in the download folder..

now lets create the ubutun vm

So now we will open the ubuntu vmware libray

you will see a plus icon in the address bar click on it to add a new virtual machine

Now we have to select the installation method.

drug the iso image unto it, and then we can begin the proccess of creating the virtual machine.

Now in the wizward setup, we need to give our system a name and password

do not select to make it accessible to home folder, for seperation of concern

also give it read write permisssion

click on continue

before we finish it up, our system should have free capacity of minimum 20G of storage space for that.

--- now if you are using the amd mac you should be good to go, but if you are not and on a newer mac we need the arm

so once you have download the arm architecture you should be able to proceed to setup the ubuntu desktop

wait for it to boot up and if you see the cursor is missing use command and control to realese it

now we need to choose the language, so I will select English

click next for accessibilty unless you require special need

keyboard layout, select english Us

let it connected to the internet vire wired connection even tho you are using wifi.

now install the ubuntu instead of trying

install it via interactive installation

what app would you like- select default selection

install propriety software, install the third party software for graphic and wifi hardware

how do you want to install - select erase disk and install

encryption and file system- select no encryption

now give your system a name

select only require password to login

next select your time zone

now click on install

and let the installation proccess do it job.

once the installation is done, then we need to restart it.

now everything is installed, you should go to show apps on the bottom left and search for terminal

when you open terminal you will see

```yaml
richpong       = logged-in user
richpong-web   = machine hostname
~              = current user’s home directory
$              = normal user account
```

run this command to check the version of the ubutu you have
`lsb_release -a`
you should see something like this
Expected output should identify Ubuntu 24.04 LTS.

Now lets update the system from the commandline

`sudo apt update` = refreshing the package index

`sudo apt upgrade` = install the available package updates

`sudo` = given adminstrative previlleges

now we need to insall vmware integeration tools
`sudo apt install -y open-vm-tools open-vm-tools-desktop`

after installing we can now reboot the system

`sudo reboot`
