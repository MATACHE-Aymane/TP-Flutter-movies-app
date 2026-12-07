class User {
  String id;
  String name;
  String email;
  String password;
  DateTime createdAt;
  User({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.createdAt,
  });
  String getInitials() {
    List<String> parts = name.split(' ');

    if (parts.isEmpty || parts[0].isEmpty) {
      return parts[0][0].toUpperCase() +
          parts[1][0].toUpperCase();
    }
    return parts[0][0].toUpperCase();
  }
}
