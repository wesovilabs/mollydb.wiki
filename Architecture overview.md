
## MollyDB Hierarchy

MollyDB works in a distributed way and it's able to deal with storage that are 
hosted on different paths.

Hierarchy in mollydb is defined as:

### Storage
A storage can be defined as a place where documents are hosted. 
So far, only local directories are supported but in the near future other 
places such as **ssh directory**, **database collections** or even git 
repository could be understand as **a storage**
 
Sample of storage would be: 
- file:/var/data/databases 
- file:/var/data/micro-services
 
 
### Documents
As is said in the storage paragraph description, a storage contains documents.
So far, **only files with yml extension are supported**. 

For example, the storage database, in path *file:/var/data/databases*  
contains the files: *mongodb.yml*, *mysql.yml* and ListOfDocuments.docs, but 
only the following will be understood as document.  
- mongodb.yml  
- mysql.yml


### Property
A property is defined as any configurable value in a document
For example, a document api-gateway.yml whose content is:
   
   ```yaml
   self:
     port: 7000
     address: 0.0.0.0
   log:
     level: DEBUG
   services:
     accounts:
       address: localhost:7001
   ```
 
 provides the following properties:
 - self.port
 - self.addres
 - log.level
 - services.accounts.address 


### Scenario

A clear scenario is showed below


![mollydb](assets/architecture-overview.png)


