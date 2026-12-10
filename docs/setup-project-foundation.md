# Setting up the project foundation.

so now, we have learn something about git, we are moving on with setting up the project foundation for our DevOp Pro project.

so now, we have the application from our ubuntu machine, but usually we will be working from our local machine not the servers directly, so we need to now, clone the project, into our local machine

- Go to Github and clone the project that we have already push to gihub on our local machine by visiting this link `https://github.com/Richpong212/RichPong-Farms`
- now click the green button called code and copy the ssh clone link, remember use the same methos we did to authenticate with github using ssh like we did in the previous lesson. `git@github.com:Richpong212/RichPong-Farms.git` - ssh link to clone the repo.

- make a folder on your local computer called project.
  inside that folder, clone the repo onto your local machine by running the git command:

`git clone https://github.com/Richpong212/RichPong-Farms.git`

and remeber to also ensure you have installed git on your local machine as well, just like we have done in the previous lessons

so once you clone it into your local machine, download VScode, which is going to be our prefered IDE.

IDE = Integrated Development Environment.

so if you visit the vscode link you should be able to down it for your machine `https://code.visualstudio.com/download?_exp_download=d53503e735`

Now open the Vscode and open your project folder

on the vscode task bar, look for terminal and open an integreated terminal on in the vscode.

now you will see the terminal open in your root project folder.

in there we should be able to run some command now

rember the linux basic we just did. We are going to need them all the time.

run `ls` to list the files we have

run `git branch ` - to view the branch- whenever you clone a project you will be in the main branch, so to change to the `dev` branch we will do the following

run `git branch -a` - to view all the branches

now change to the dev branch because we never work from the main, we have to promote the code base from dev to staging.

run git checkout `git checkout dev` - this takes us to the dev branch.

That is where we shall begin our work from

now verify the branch by runing `git branch`

now lets clone a working fullstack application into our application and then begin working with it.

Software is all about client and API working together depending if you are build a GUI application.

so we will use the full stack project for our farm

Now lets clone the fullstack application for our farm into our repo now

Go to my github repo `https://github.com/Richpong212`

look for web application setup

get the application link to clone into our repo

so from our vscode terminal ensure we are in the Richpong-farms folder

now clone the repo into our Richpong-Farms folder
run `git clone git@github.com:Richpong212/Web-Application-Setup.git .`
so now `.` to clone the project into this a exact folder.

you will be confronted with error `fatal: destination path '.' already exists and is not an empty directory.`

so what we have to do now before we run the command again is to remove the existing files.

run `rm -rf readme.md .git ` to remove the existing readme file

now run the command again
run `git clone git@github.com:Richpong212/Web-Application-Setup.git .`

now you should be able to clone everything into the folder

now we should have the application now in our system

right click on the frontend folder in vscode and open a new terminal at it.

so now, this is where as a DevOps engineer, you need to talk to developers and find out how the run the application.

Now in the next phase we are going learn about docker, getting our application code to run and deep dive into docker
