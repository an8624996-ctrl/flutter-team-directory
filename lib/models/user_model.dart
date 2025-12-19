class UserModel {
  final String firstName;
  final String lastName;
  final String email;
  final String thumbnail;
  final String largeImage;
  final String city;
  final String phone;

  UserModel({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.thumbnail,
    required this.largeImage,
    required this.city,
    required this.phone,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      firstName: json['name']['first'],
      lastName: json['name']['last'],
      email: json['email'],
      thumbnail: json['picture']['thumbnail'],
      largeImage: json['picture']['large'],
      city: json['location']['city'],
      phone: json['phone'],
    );
  }

  String get fullName => "$firstName $lastName";
}