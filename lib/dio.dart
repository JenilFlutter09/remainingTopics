import 'package:dio/dio.dart';
class ApiService {
  final Dio dio = Dio();

  Future<List<User>> fetchUsers() async {
    final response =
    await dio.get('https://jsonplaceholder.typicode.com/users');

    List data = response.data;
    return data.map((e) => User.fromJson(e)).toList();
  }
}

class User {
  final int id;
  final String name;
  final String email;

  User({
    required this.id,
    required this.name,
    required this.email,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
    );
  }
}


