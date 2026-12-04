# About
Pipeline 1: Self service database creation. It uses allowing a Dev team to create databases for develpoment efforts. 
Pipeline 2: Generates a dashboard of the database inventory

**Features**


**Skills Demonstrated**
1. SQL Server
1. Windows
1. Powershell
1. AWS EC2
1. Python
1. Bash
1. Git Actions
1. Yaml
1. Windows
1. Credentials security
1. Debugging
1. Integration of AI generated code


# Pipeline 1: Create a request and a database is created
## Getting Started
Follow these steps to create a 
1. Go to https://github.com/users/gavinjny/projects/4/views/1
2. Create a database issue
![alt text](./images/2025-06-02_12-35-49.jpg "optional title")

## Triggers
Creation or update of a Database Creation Request issue 

## Steps Followed
### 1. Create ticket

### 2. Pipeline initiates
1. Create child image – role specific changes(web, db)
    1. Customize server - Ansible
    1. Test deployment - Ansible assertion
        1. Latest patches 
        1. Timezone change to New York
        1. Services running with Ansible
        1. Localhost requests are working
    1. Was the build successful?
        1. Yes - Tag the image with name of v[Date].[Base image build ID].[Role image build ID]
        1. No – Delete image
### 3. Deploy database
**Terraform**
1. Rolling deployment of the latest role image - ALB
1. Create autoscaling group - ASG

### 3. Observer database created


## Todo
1. Pre-deployment automated checks
    1. Check if server has disk space
1. Post-deployment automated checks
    1. Confirm database is in online state
    1. Confirm database is 
1. Approval gate so management can approve requests
1. Tag databases with creator, expiration date and issue ID
1. Assign access per database


# Pipeline 2: Update database inventory dashboard

## Triggers
 - Initates upon completion of the databasef provision workflow 

## Todo
1. On dashboard, display lease expiration date per database
1. Display backup history per database
1. Dashboard updates every 15 minutes