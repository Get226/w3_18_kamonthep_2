class User{
  final String id;
  final String name;
  final String avatar;
  final int age;
  final String city;
  final String birthday;

  User({
    required this.id,
    required this.name,
    required this.avatar,
    required this.age,
    required this.city,
    required this.birthday


});

  factory User.fromJson(Map<String,dynamic>json){
    return User(
      id: json['id'],
      name: json['name'],
      avatar: json['avatar'],
      age: json['age'],
      city: json['city'],
      birthday: json['birthday']
    );
  }
}