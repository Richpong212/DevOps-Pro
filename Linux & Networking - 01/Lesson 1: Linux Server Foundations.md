# Lesson 1: Linux Server Foundations

## Core Concept

- ###### Everything is a File:

```yaml
Your computer is organized in a file system.  The computer hardware, setting, and running process are represented in a file system. For instance your system configurations lives in a folder called `/etc` and system logs are also located in a file under the folder `/var/log`
```

- ###### The Principle of Least Privelege:

```yaml
The principle of least priveleges means to give the least permissible actions to a user, application or a system. We never should routinely operate under root superuser. We create a standard user and grant the user temporary access via administrative right called sudo.

To drive the point home: when we  buy a new mac and we are setting it up, we create a personal account on the operating system. The is the user account and not the root user even tho we own the computer.
```

![Mac User](macuser.png)

- ###### File Permissions:

  ```text
  According to W3Techs, approximately 65% of websites
  with a known operating system are powered by Linux.

  As DevOps engineers, we must understand how Linux
  controls access to files and directories.

  There are three types of permissions:

  - Read    (r = 4)
  - Write   (w = 2)
  - Execute (x = 1)

  These permissions can be assigned to three categories:

  - Owner  (u) - The user who owns the file.
  - Group  (g) - Members of the file's assigned group.
  - Others (o) - Everyone else.

  ```

  Assigning Permission to a file
  ![File Permission](file-permission.png)

  ```text
  For instance if we have configure a file like config.yaml and given it permission it is going be in this format
  -rw-r-----@ 1 kwakurich staff 0 Dec 8 23:38 config.yaml
  ```

  Symbols and meanings
  ![linux symbols and meanings](linux-symbols.png)

  Source: https://w3techs.com/technologies/details/os-linux
