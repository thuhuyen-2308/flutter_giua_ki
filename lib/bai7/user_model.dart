// File: models/user_b7_model.dart

class User {
  final int id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final String gender;
  final String image;
  final int age;
  final String birthDate;
  final String bloodGroup;
  final String eyeColor;
  final double height;
  final double weight;
  final Hair hair;
  final String ip;
  final String macAddress;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.image,
    required this.age,
    required this.birthDate,
    required this.bloodGroup,
    required this.eyeColor,
    required this.height,
    required this.weight,
    required this.hair,
    required this.ip,
    required this.macAddress,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int,
      username: json['username'] as String,
      email: json['email'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      gender: json['gender'] as String,
      image: json['image'] as String,
      age: json['age'] as int,
      birthDate: json['birthDate'] as String,
      bloodGroup: json['bloodGroup'] as String,
      eyeColor: json['eyeColor'] as String,
      height: (json['height'] as num).toDouble(),
      weight: (json['weight'] as num).toDouble(),
      hair: Hair.fromJson(json['hair'] as Map<String, dynamic>),
      ip: json['ip'] as String,
      macAddress: json['macAddress'] as String,
    );
  }
}

class Hair {
  final String color;
  final String type;

  Hair({required this.color, required this.type});

  factory Hair.fromJson(Map<String, dynamic> json) {
    return Hair(
      color: json['color'] as String,
      type: json['type'] as String,
    );
  }
}