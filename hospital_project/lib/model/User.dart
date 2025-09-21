enum Role {
  AdminPanel,
  Doctor,
  Patient,
  Staff,
  LabPanel,
}

class User {
  String? name;
  String? username;
  String? email;
  String? password;
  Role? userRole;

  User({this.name, this.username, this.email, this.password, this.userRole});

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'username': username,
      'email': email,
      'password': password,
      'userRole': userRole.toString().split('.').last,
    };
  }
}
