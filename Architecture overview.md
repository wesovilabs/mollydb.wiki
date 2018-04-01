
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


## Registering a storage

Once mollydb is up and running we must proceed to **register a storage** in the
 system. We can do it by making use of the provided **GraphQL API**.
 
```bash
curl -XPOST http://localhost:9090/graphql \
  -H 'Content-Type: application/graphql' \
  -d 'mutation registerI18nDirectory { register(path:"resources/data/i18n",  
        name:"i18n"){ name len documents { name } } }' \
```

Once the storage is registered in mollydb, a daemon will be launch 
and it will monitor documents in the storage. In case of a new documentis 
created mollydb will be updated. The same occurs when a file is deleted 
or a file is modified. 

## Creating a hook

Mollydb provide you a way yo avoid being making connections every now and 
then if you need to be informed whena  property is changed.

To do this we can make use of the **hooks**. So far, only Rest hooks are 
supported. Yo will create a hook by setting the **property path** you want
 to listen and the url and verb that will be invoked when the property changed.

**RestHook** 
 
```bash
curl -XPOST http://localhost:9090/graphql \
  -H 'Content-Type: application/graphql' \
  -d 'mutation databasePortHook { propertyRestHook(uri: 
  "http://localhost:3000/properties/mongodb-port", verb: "PUT", path: 
  "mollydb://db/mongodb?key=database.port") }' 
```

*What does the above code means?*

When the poperty database.port in document mongodb (that belongs to the 
registered storage db) changes, then mollydb will make the next request **PUT 
http://localhost:3000/properties/mongodb-port** with the 
below body

```json
{
    "path": "mollydb://db/mongodb?key=database.port",
    "key": "database.port",
    "value": 27030 
}
```