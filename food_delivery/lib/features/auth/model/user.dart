class User {
  const User({
    required this.userID,
    required this.fullName,
    required this.email,
    required this.token
  });

  final int userID;
  final String fullName;
  final String email;
  final String token;

  /// لتحويل JSON إلى User
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      userID: json['userId'] as int,
      fullName: json['fullName'] as String,
      email: json['email'] as String,
      token:json['token'] as String
    );
  }

  /// لتحويل User إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'userId': userID,
      'fullName': fullName,
      'email': email,
      'token': token
    };
  }
}
