/// The signed-in user, as returned inside the login response.
///
/// Shape of the store backend:
/// `{"_id": "...", "name": "...", "email": "...", "role": "user"}`
/// Note the id field is `_id`, not `id`.
///
/// TODO(api): adjust the keys here if the user object ever changes. [raw] keeps
/// the untouched json so extra fields are not lost.
class UserModel {
  const UserModel({
    this.id,
    this.name,
    this.email,
    this.role,
    this.image,
    this.raw,
  });

  final String? id;
  final String? name;
  final String? email;
  final String? role;
  final String? image;
  final Map<String, dynamic>? raw;

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: (json['_id'] ?? json['id'])?.toString(),
        name: (json['name'] ??
                json['fullName'] ??
                json['firstName'] ??
                json['username'])
            ?.toString(),
        email: json['email']?.toString(),
        role: json['role']?.toString(),
        image: (json['image'] ?? json['avatar'] ?? json['photo'])?.toString(),
        raw: json,
      );

  /// Null when the map carries no user fields at all, so a response that only
  /// has a token does not produce an empty user.
  static UserModel? tryFromJson(Map<String, dynamic> json) {
    final bool hasUser = json['_id'] != null ||
        json['id'] != null ||
        json['name'] != null ||
        json['email'] != null;
    return hasUser ? UserModel.fromJson(json) : null;
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? role,
    String? image,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      image: image ?? this.image,
      raw: raw,
    );
  }

  String get displayName {
    if (name != null && name!.isNotEmpty) return name!;
    if (email != null && email!.isNotEmpty) return email!;
    return 'user';
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        if (id != null) '_id': id,
        if (name != null) 'name': name,
        if (email != null) 'email': email,
        if (role != null) 'role': role,
        if (image != null) 'image': image,
      };

  @override
  String toString() => 'UserModel(id: $id, name: $name, email: $email)';
}
