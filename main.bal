import ballerina/http;

// HTTP listener on port 8080
listener http:Listener httpListener = check new (8080);

// Person REST API service
service /api on httpListener {

    // Get all persons
    resource function get persons() returns Person[] {
        return personTable.toArray();
    }

    // Get a specific person by ID
    resource function get persons/[int id]() returns Person|http:NotFound {
        Person? person = personTable[id];
        if person is () {
            return http:NOT_FOUND;
        }
        return person;
    }

    // Create a new person
    resource function post persons(@http:Payload NewPerson newPerson) returns Person|error {
        Person person = {
            id: nextPersonId,
            name: newPerson.name,
            age: newPerson.age,
            email: newPerson.email
        };
        personTable.add(person);
        nextPersonId = nextPersonId + 1;
        return person;
    }

    // Update an existing person
    resource function put persons/[int id](@http:Payload NewPerson updatedPerson) returns Person|http:NotFound {
        Person? existingPerson = personTable[id];
        if existingPerson is () {
            return http:NOT_FOUND;
        }
        Person person = {
            id: id,
            name: updatedPerson.name,
            age: updatedPerson.age,
            email: updatedPerson.email
        };
        personTable.put(person);
        return person;
    }

    // Delete a person
    resource function delete persons/[int id]() returns http:Ok|http:NotFound {
        Person? removedPerson = personTable.remove(id);
        if removedPerson is () {
            return http:NOT_FOUND;
        }
        return http:OK;
    }
}
