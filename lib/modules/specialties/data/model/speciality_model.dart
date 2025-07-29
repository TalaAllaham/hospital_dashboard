class SpecialityModel {
 final int id;
 final String name;
 final String createdAt;
 final String updatedAt;

  SpecialityModel({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt
  });

  factory SpecialityModel.fromJson(Map<String, dynamic> json) {
    return SpecialityModel(
    id : json['id'],
    name : json['name'],
    createdAt : json['created_at'],
    updatedAt  : json['updated_at']
    );
  }

 factory SpecialityModel.empty() {
   return SpecialityModel(
     id: 0,
     name: '',
     createdAt: '',
     updatedAt: '',
   );
 }


}