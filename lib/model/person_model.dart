class PersonModel {
    PersonModel({
        required this.id,
        required this.name,
        required this.age,
        required this.profession,
    });

    final String? id;
    final String? name;
    final int? age;
    final String? profession;

    factory PersonModel.fromJson(Map<String, dynamic> json){ 
        return PersonModel(
            id: json["id"],
            name: json["name"],
            age: json["age"],
            profession: json["profession"],
        );
    }

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "age": age,
        "profession": profession,
    };

}
