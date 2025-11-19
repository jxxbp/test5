import 'dart:convert';

import 'package:test5/models/user.dart';

class ApiService {
  static const String mockData = '''
  [
    {
      "id": 1,
      "name": "Leanne Graham",
      "username": "Bret",
      "email": "leanne.graham@example.com",
      "address": {
        "city": "Gwenborough"
      },
      "company": {
        "name": "Romaguera-Crona"
      },
      "website": "hildegard.org"
    },
    {
      "id": 2,
      "name": "Ervin Howell",
      "username": "Antonette",
      "email": "ervin.howell@example.com",
      "address": {
        "city": "Wisokyburgh"
      },
      "company": {
        "name": "Deckow-Crist"
      },
      "website": "anastasia.net"
    },
    {
      "id": 3,
      "name": "Clementine Bauch",
      "username": "Samantha",
      "email": "clementine.bauch@example.com",
      "address": {
        "city": "McKenziehaven"
      },
      "company": {
        "name": "Romaguera-Jacobson"
      },
      "website": "ramiro.info"
    },
    {
      "id": 4,
      "name": "Patricia Lebsack",
      "username": "Karianne",
      "email": "patricia.lebsack@example.com",
      "address": {
        "city": "South Elvis"
      },
      "company": {
        "name": "Robel-Corkery"
      },
      "website": "kale.biz"
    },
    {
      "id": 5,
      "name": "Chelsey Dietrich",
      "username": "Kamren",
      "email": "chelsey.dietrich@example.com",
      "address": {
        "city": "Roscoeview"
      },
      "company": {
        "name": "Keebler LLC"
      },
      "website": "demarco.info"
    }
  ]
  ''';

  Future<List<User>> fetchUsers() async {
    try {
      await Future.delayed(Duration(seconds: 1));

      List<dynamic> data = json.decode(mockData);
      return data.map((json) => User.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Не удалось загрузить данные $e');
    }
  }
}
