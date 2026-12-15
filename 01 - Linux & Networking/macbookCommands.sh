#!/bin/bash

## check if youcan reach the server with its Ip
ping -c 2 172.16.71.131

## Now verify we can reach the server and port 22 is open using Netcat
nc -zv 172.16.71.131 22

##Flag	Meaning
## nc	Netcat — a networking utility.
## -z	Checks for open ports without sending application data.
## -v	Verbose — displays detailed output.

## Check the SSH key on mac
ls -la ~/.ssh/

### Copy our public key to the remote server
ssh-copy-id -i ~/.ssh/localtest.pub codegenitor@172.16.71.131

### when we connect first time ssh ask for finger print confirmation and that is called
### host verification


## ssh-copy-id appends the public key to
## ~/.ssh/authorized_keys on the remote server

### Connect using our private key
ssh -i ~/.ssh/localtest codegenitor@172.16.71.131 

## veriy  the authorized public key
cat ~/.ssh/authorized_keys

## on the mac run 
cat ~/.ssh/localtest.pub


