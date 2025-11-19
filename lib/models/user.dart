class User {
  final int id;
  final String name;
  final String username;
  final String email;
  final Address address;
  final Company company;
  final String website;

  User({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.address,
    required this.company,
    required this.website,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      username: json['username'],
      email: json['email'],
      address: Address.fromJson(json['address']),
      company: Company.fromJson(json['company']),
      website: json['website'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'username': username,
      'email': email,
      'address': address.toJson(),
      'company': company.toJson(),
      'website': website,
    };
  }
}

class Address {
  final String city;

  Address({required this.city});

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(city: json['city']);
  }

  Map<String, dynamic> toJson() {
    return {'city': city};
  }
}

class Company {
  final String name;

  Company({required this.name});

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(name: json['name']);
  }

  Map<String, dynamic> toJson() {
    return {'name': name};
  }
}
