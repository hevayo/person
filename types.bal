// Person record type definition
public type Person record {|
    readonly int id;
    string name;
    int age;
    string email;
|};

// Request type for creating a new person (without id)
public type NewPerson record {|
    string name;
    int age;
    string email;
|};
