// ignore_for_file: file_names

class UserModel {
  String? firstName;
  String? lastName;
  String email;
  String password;
  String? phoneNumber;
  String? search;
  UserModel({
    this.firstName,
    this.lastName,
    required this.email,
    required this.password,
    this.phoneNumber,
    this.search,
  });

  // ignore: non_constant_identifier_names
  get UserMertadata => null;
}
