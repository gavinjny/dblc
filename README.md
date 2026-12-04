# About
This project is a demonstrates self service database creation. It uses allowing a Dev team to []


**Features**


**Skills Demonstrated**
1. SQL Server
1. Windows
1. Powershell remoting
1. AWS EC2
1. Python
1. Bash
1. Git Actions CI/CD pipeline
1. Yaml
1. Windows
1. Credential security
1. Debugging
1. Integration of AI generated code


# Pipeline 1: Create a request and a database is created
## Getting Started
Follow these steps to create a 
1. Go to https://github.com/users/gavinjny/projects/4/views/1
2. Create a database issue
![alt text](./images/2025-06-02_12-35-49.jpg "optional title")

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
1. 
