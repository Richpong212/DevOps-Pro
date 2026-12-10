# Git and github foundamentals for Devops

Git = open source software
git helps us keep tracks of our project.
so git is a software for version control.
Version control is keeping version or stages of changes of our application
so if we are build and app day one we have one line of code and day 2 we have 5. we commit the code and help us to go back if we want to go back to a prev. version

github = software own by microsoft and build around git.

So now, lets imagine if we are building a financial application, and the application your computer crash, you loose everything. Git & github for us engineers and devlopers, helps us mitigate this problem. so with git and github, we can now keep our application code in a repository... Now when we have the code in the repo its versioned as well for changes.

Lets begin by creating a github account. Github = a place to keep our application code.

Go to Github: `https://github.com/`
create a new account and then login into your account.

## configure git on your machine

we need to login git on our machine so that we can be able to push code into our github account to store our code.

Every git commit needs your identity
we need to configure the identity by running

`git config --global user.name "codegenitor"` = use the same as your github account username

`git config --global user.email "youremail@codegenitor.com"` = use the same as your github account email you used to signup

`git config list` = verify your github credentials for git

Create a PAT = personal access token

- click on your profile picture
- click on settings
- scroll down, on the left side, look for developer setting
- click on token(classic) - to create a token

so now you will use this to login to clone a project onto your work station

You must do this every time you have to clone a project.

The best way to do this, is via ssh.

## configure git credential via ssh

- generate the ssh key
  `ssh-keygen -t ed25519 -C "youreamil@codegenitor"`

now press enter to save it to the file path suggest.

press enter when you are asked for the passphrase

for confirming oassphrase press enter too

- now to verify run this command
  `ls ~/.ssh`

now you will see this file

id_ed25519 = the private key that need to stay on your computer to authenticate with the public key from github.

id_ed25519.pub = this is the shareable public key.

run `cat /home/codegenitor/.ssh/id_ed25519.pub` - to view the public key and copy it for github

- Go back to github, click on your profile
- on the left side, select ssh and gpg key
- add a new ssh key

now past in the key and save

- Once saved, lets test the ssh connection with git if it works,
  `ssh -T git@github.com`

write yes to confirm you want to configure ssh connection

then you will be successfully aithenticate with github

now we will be able to clone git projects as much as we want.
