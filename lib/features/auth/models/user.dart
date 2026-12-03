class User {
  final String id;
  final String email;
  final String displayName;
  final DateTime createdAt;

User({
  required this.id,
  required this.email,
  required this.displayName,
  required this.createdAt,
});

factory User.fromJson(Map<String, dynamic> json){
  return User(
    id: json['id'],
    email: json['email'],
    displayName: json['display_name'],
    createdAt: DateTime.parse(json['created_at']),
  );
 }  
}