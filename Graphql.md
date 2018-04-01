## GraphQL

MollyDB provides a GraphQL API that can be consumed easily

### Types

Types managed by GraphQL API are the below

#### Storage
A mollyDB storage.

**Fields**
- **documents**: The list of documents that belong to this storage
- **len**: The number of documents in the storage
- **name**: The name of a storage

#### Document
A mollyDB document.

**Fields**
- **name**: The name of the document. 
- **len**: The number of properties in the document.
- **properties**: List of properties of the document

#### Property
Document content

**Fields**:
- **key**: The key of the property
- **path**: The path of the property
- **value**: The value of the property

### Queries

### Mutations