# wazuh-home-lab
Wazuh Home Lab (WIP)

My first cybersecurity project! I was inspired to build this after doing
the Kibana challenge at DIV0, and wanted to learn how a SIEM works by
setting one up myself.

## Inspiration
This project was inspired by the DIV0 Kibana challenge. I also did the
leaked .env challenge, and wrote up what I learned here:
[Leaked .env challenge writeup](https://docs.google.com/document/d/1GzsTryX37l-Hv3APcd_ovjizWy9xlORudgBCVBCcZKc/edit?usp=sharing)

!! also i will be adding more agents, as of 28/11/26 i have 1 ubuntu user, will be adding a windows user agent soon

## Updates
1.0 29/11/26: Added a Windows Machine, 2 agents as of now including Ubuntu


## Goal
Set up a Wazuh SIEM, simulate suspicious activity on an endpoint, and see how alerts show up in the dashboard 

## Lab Setup
Lenovo T480: Wazuh server, Ubuntu 16GB Ram, all in one installer (manager, indexer, dashboard)
HP Laptop: Ubuntu User Agent Host and Windows Host, Ubuntu VM in Virtual Box, stored on an external 1 TB SSD

VM runs the Wazuh agent and reports to the T480 over my home network

## Progress
I used a script from Claude to generate harmless sus activity on the agent
scripts/lab.sh generates:
- Failed SSH logins using fake usernames
- Unauthorized sudo attempts
- User and group changes
- File integrity changes (create, edit, chmod, del)

## Screenshots
(always updating)
## Ubuntu Agent 
![Agent overview](agent-overview.png)

## Security events after running the script 
![Security events](security-events.png)

## What the script does (this is simplified because i did not write the script)
Setup: tells Wazuh to watch one test folder.
Fake attacks, 3 times:
- tries to log in with fake usernames (guessing accounts)
- tries to use admin powers when it shouldn't (sudo)
- adds and removes a user and group
- creates, edits, and deletes a file in the watched folder

Cleanup: deletes everything it made.

## Windows Agent
![Windows agent](windows-agent.png)
As of now, I haven't ran anything



