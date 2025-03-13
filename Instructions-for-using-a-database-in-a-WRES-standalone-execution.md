
The WRES has been tested with Postgres and H2 databases. The instructions below use Postgres as an example, but should be applicable to other databases compatible with the libraries employed in the WRES. 

# How do I setup the database for use?

These instructions assume that the database server is already prepared and configured for use. 

Discuss creating the database (e.g., wres8), the user (wres_user8), the user password (and .pgpass), the certificate. 

Also discuss the minimum number of connections. What does the WRES use by default? 

From VLab 111494

```
postgres=# CREATE USER wres_user8;
CREATE ROLE
postgres=# create database wres8 owner wres_user8 ;
CREATE DATABASE
postgres=# \c wres8 
postgres=#  create schema wres authorization wres_user8;
CREATE SCHEMA
postgres=# ALTER USER wres_user8 WITH PASSWORD '[a suitably long password]';
ALTER ROLE
postgres=# ALTER ROLE wres_user8 CONNECTION LIMIT 500;
```

# How do I direct the WRES to use that database?

System properties should cover it. 