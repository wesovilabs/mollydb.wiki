MollyDB provides a GraphQL API that can be consumed easily

## Types

Types managed by GraphQL API are the below

### Storage
A mollyDB storage.

*Fields*
- **documents**: The list of documents that belong to this storage
- **len**: The number of documents in the storage
- **name**: The name of a storage

### Document
A mollyDB document.

*Fields*
- **name**: The name of the document. 
- **len**: The number of properties in the document.
- **properties**: List of properties of the document

### Property
Document content

*Fields*:
- **key**: The key of the property
- **path**: The path of the property
- **value**: The value of the property

## Queries

**storageList(name: String = "any"): [Storage]** 

This query allow us to deep  from the root of the mollyDB system until a 
Property definition.

*Sample*

**request**
```graphql
query StorageQuery {
  storageList { # optional filter name
    name
    len
	documents(name: "mongodb") { # optional filter name
      name
      len
      properties { # optional filter key
        key
        value
        path
      }
    }
  }
}
```
**response**
```json
{
  "data": {
    "storageList": [
      {
        "documents": [],
        "len": 6,
        "name": "i18n"
      },
      {
        "documents": [
          {
            "len": 4,
            "name": "mongodb",
            "properties": [
              {
                "key": "database.hostname",
                "path": "mollydb://db/mongodb?key=database.hostname",
                "value": "mongodb.wesovilabs.com"
              },
              {
                "key": "database.port",
                "path": "mollydb://db/mongodb?key=database.port",
                "value": "27030"
              },
              {
                "key": "database.credentials.username",
                "path": "mollydb://db/mongodb?key=database.credentials.username",
                "value": "root"
              },
              {
                "key": "database.credentials.password",
                "path": "mollydb://db/mongodb?key=database.credentials.password",
                "value": "secret"
              }
            ]
          }
        ],
        "len": 3,
        "name": "db"
      },
      {
        "documents": [],
        "len": 3,
        "name": "ms"
      }
    ]
  }
}
```

**properties(storage:String = "any" document:String = "any" property:String =
 "any"): [Property]** 

Find properties by filtering records by the name of the  storage or/and the 
name of the document or/and the key of the property. Default value for 
filters is any. The output is an array of type Property

*Sample*

**request**
```graphql
query FindProperties {
  properties(storage: "ms", property: "log.level") {
    path
    key
    value
  }
}
```

**response**

```json
{
  "data": {
    "properties": [
      {
        "key": "log.level",
        "path": "mollydb://ms/api-gateway?key=log.level",
        "value": "${mollydb://ms/global?key=log.level}:DEBUG"
      },
      {
        "key": "log.level",
        "path": "mollydb://ms/global?key=log.level",
        "value": "DEBUG"
      },
      {
        "key": "log.level",
        "path": "mollydb://ms/ms-account?key=log.level",
        "value": "DEBUG"
      }
    ]
  }
}
```



**property(path: String): Property** Find a property in any document of any 
storage by the connection path.  This is an unique value for each property in
 all the mollydb system. The output is a single Property

*Sample**

**request**

```graphql
query PropertyPath {
  property(path: "mollydb://db/mongodb?key=database.hostname") {
    path
    key
    value
  }
}
```

**response**
```json
{
  "data": {
    "property": {
      "key": "database.hostname",
      "path": "mollydb://db/mongodb?key=database.hostname",
      "value": "mongodb.wesovilabs.com"
    }
  }
}
```

## Mutations

**register(name: String!path: String!): Storage**

The purpose of this mutation is registering a new storage into mollyDB

*Sample**

**request**
```graphql
mutation registerI18nDirectory {
  register(path: "resources/data/i18n", name: "i18n") {
    name
  }
}
```

**response**
```json
{
  "data": {
    "register": {
      "name": "i18n"
    }
  }
}
```

**propertyRestHook(uri: String! verb: String! path: String!): String**

The purpose of this mutation is hook property and be notified when these have
 changed

*Sample**

**request**
```graphql
mutation AddHook {
  propertyRestHook(
    uri: "http://localhost:3000/properties/mongodb-port", 
    verb: "PUT", 
    path: "mollydb://db/mongodb?key=database.port"
  )
}
```

**response**
```json
{
  "data": {
    "propertyRestHook": "property hooked"
  }
}
```