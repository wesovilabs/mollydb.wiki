
## MollyDB Items

MollyDB works in a distributed way and it's able to deal with storage that are 
hosted on different paths.

Hierarchy in mollydb is defined as:

- **storage**: Understanding a storage as a place where documents are hosted.
 
 Sample of storage would be: 
    - *file:/var/data/databases* or 
    - *file:/var/data/micro-services*
 
 
- **document**: Document is any (supported) configuration file that contains 
information. So far, **only files with yml extension are supported**. 
Obviously, only documents in a  registered storage will be  explored. 

  For example, the storage database, in path *file:/var/data/databases* 
  contains the files: *mongodb.yml*, *mysql.yml* and ListOfDocuments.docs, but
  only the following will be understood as document.  
    - *mongodb.yml*  
    - *mysql.yml* 


- **property**: A property is defined as any configurable value in a document
. It's meant

   A document api-gateway.yml whose content is:
   
   ```yaml
   self:
     port: 7000
     address: 0.0.0.0
   log:
     level: ${mollydb://ms/global?key=log.level}:DEBUG
   services:
     accounts:
       address: localhost:7001
   ```
 
 provides the following properties:
 - self.port
 - self.addres
 - log.level
 - services.accounts.address 


A clear scenario is showed below


![mollydb](assets/architecture-overview.png)


