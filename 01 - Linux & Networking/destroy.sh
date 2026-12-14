#!/bin/bash

## Remove our authorized public key from server
nano ~/.ssh/authorized_keys

## view the key on Mac
cat ~/.ssh/localtest.pub

## Remove from Mac 
rm -rf ~/.ssh/localtest localtest.pub