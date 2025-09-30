class UserModel {
  String id;
  String name;
  String email;
  String job;
  String photoUrl;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.job,
    required this.photoUrl,
  });

  Map<String, dynamic> toMap() {
    return {'name': name, 'email': email, 'job': job, 'photoUrl': photoUrl};
  }

  factory UserModel.fromMap(Map<String, dynamic> data, String id) {
    return UserModel(
      id: id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      job: data['job'] ?? '',
      photoUrl: data['photoUrl'] ?? '',
    );
  }
}
