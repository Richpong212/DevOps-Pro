## Part 1 Lab: Setting Up Your Linux Development Environment

vist `https://profile.broadcom.com/web/registration` and create an account. once done,
you must be login into your account.

To regist a new account go here: `https://profile.broadcom.com/web/registration`

to login into your existing account go here: `https://access.broadcom.com/default/ui/v1/signin/`

click on login and type in your credentials to login into the portal

once you login successfully, you will get to this page:

`https://support.broadcom.com/web/ecx/home`

on the home page search for VMware

it will take you to this page

`https://support.broadcom.com/group/ecx/search?searchString=vmware`

on this page look on the left side menu and select `my downloads`

You will see this page `https://support.broadcom.com/group/ecx/downloads`

you will see `Free Software Downloads available HERE`

click on it.

it will then take you to the download page `https://support.broadcom.com/group/ecx/free-downloads`

Lets filter what we need

- select the first box with All division and SELECT `Vmware`
  click on search
  look for `VMware Fusion`
  click on that

and it will take you to this page:`https://support.broadcom.com/group/ecx/productdownloads?subfamily=VMware%20Fusion&freeDownloads=true`

select vmware fusion 13 - a drop down will open and then select the latest version `13.6.4`

You will land on this page `https://support.broadcom.com/group/ecx/productfiles?subFamily=VMware%20Fusion&displayGroup=VMware%20Fusion%2013&release=13.6.4&os=&servicePk=533271&language=EN&freeDownloads=true`

swipe to the left and then click the download button.

now, it should ask you for verification before you download it for trade compliance.

once you fill out your details, you should be able to download now.

## Lets create our project repo on git and push our first code to github

- on github click the plush icon to add a new repo call it richpongfarms

- choose the visibilty, for now, we will select public but if you are ever building for private use, select private.
- then click on creat the repo.

now lets clone the repo on our ubuntu machine

click on the project,
now you will see a green button called code, click on that,
click on the ssh and copy the link

back on the terminal run this command,

`git clone git@github.com:Richpong212/richpongfarms.git`

Branches, we need to create 3 working branches. One for dev, staging, and prod.

dev is going to be used for when developer pushes code, we want to test at development level. Staging should match closely to production. And prod is going to be the main branch. Prod is what customers will have access to.
