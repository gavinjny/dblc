**DBLC**<br>
Self-Service Database Life Cycle<br>
![alt text](./images/logo.jpg "logo")<br>


# Overview
**Pipeline 1:** Self-service database creation. Create a GitHub Issue and a SQL database is created on AWS EC2 on your behalf
- [GibHub Issues](https://github.com/users/gavinjny/projects/4/views/1)
- [Workflow](https://github.com/gavinjny/dblc/actions/workflows/database-create.yml)

**Pipeline 2:** Generates a database inventory dashboard to provide requestors with visibility into provisioned databases.
- [Workflow](https://github.com/gavinjny/dblc/actions/workflows/database-dashboard.yml)
- [Dashboard](https://gavinjny.github.io/dblc/)

## Pipeline 1: Database Provision

### Features
1. Runs after a GitHub Issue is created or updated
1. Creates a new database based on a existing database backup or empty database
1. Standardized reqests
1. Validation if database already exists
1. Github Issue captures:
    - database deletion date
    - database backup retention period
    - database access list
    - approval manager
    - business justification
1. Moves Github ticket to done state
1. Notifies requestor when provisioning is completed

### Skills Demonstrated
1. Windows Server 2025 Datacenter
1. Windows SQL Server 2025
1. PowerShell
1. AWS EC2
1. Bash
1. Linux
1. GitHub Actions
1. Yaml
1. Windows
1. Credentials security
1. Debugging
1. Integration of AI generated code
1. GitHub Issues Template
1. GitHub Pages
1. GitHub CLI


### Getting Started
Follow these steps to create a blank database or clone a backuped database
1. Go to https://github.com/users/gavinjny/projects/4/views/1. Note: View the screenshots below as the form is not public.
2. Create a new item. Then select "Database Creation Request"
![alt text](./images/12-4-20261-48-28AM.png "optional title")
1. Fill out the form
![alt text](./images/12-4-20261-50-04AM.png "optional title")
![alt text](./images/12-4-20261-51-52AM.png "optional title")
![alt text](./images/12-4-20261-52-36AM.png "optional title")
1. Submitting the form triggers the database provision pipeline https://github.com/gavinjny/dblc/actions/workflows/database-create.yml
![alt text](./images/12-4-20261-53-08AM.png "optional title")
![alt text](./images/12-4-20261-53-52AM.png "optional title")
1. The requested database is created on the EC2 instance
![alt text](./images/12-4-20261-46-50AM.png "optional title")
1. The ticket state is set to done
1. Database inventory dashboard is updated

### Pipeline Trigger
Creation or update of a Database Creation Request issue 


### Todo
1. Pre-deployment automated checks
    1. Check if server has disk space
    1. Check if backup is valid
1. Post-deployment automated checks
    1. Confirm database is in online state
    1. Confirm database logical names are correct
    1. Confirm requested users/groups have requested access
    1. Confirm database is valid
1. Approval gate so management can confirm requests
1. Tag databases with owner, database deletion date and issue ID
1. Assign access per database
1. Capacity testing for restore jobs
1. Concurrency troddling

# Pipeline 2: Database Dashboard
View the database inventory https://gavinjny.github.io/dblc/
![alt text](./images/12-4-20261-56-32AM.png "optional title")
![alt text](./images/12-4-20261-55-16AM.png "optional title")
![alt text](./images/12-4-20261-55-33AM.png "optional title")


### Pipeline Trigger
Workflow initates upon completion of the database provision pipeline 

### Todo
1. Display database deletion date per database
1. Display backup history per database
1. Update dashboard every 15 minutes
1. Indicate if a database has not been accessed in two weeks

