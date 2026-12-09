/// The signed-in user as the rest of the app sees it.
///
/// Plain Dart on purpose: no JSON, no Dio, no Flutter. Mapping from the API
/// payload happens in the data layer, so the UI never depends on the wire
/// format.
class User {
  const User({
    this.id,
    this.name,
    this.email,
    this.role,
    this.image,
  });

  final String? id;
  final String? name;
  final String? email;
  final String? role;
  final String? image;

  String get displayName {
    if (name != null && name!.isNotEmpty) return name!;
    if (email != null && email!.isNotEmpty) return email!;
    return 'user';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is User &&
          other.id == id &&
          other.name == name &&
          other.email == email &&
          other.role == role &&
          other.image == image;

  @override
  int get hashCode => Object.hash(id, name, email, role, image);

  @override
  String toString() => 'User(id: $id, name: $name, email: $email)';
}
