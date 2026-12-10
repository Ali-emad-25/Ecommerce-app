/// What the domain / presentation layers see. The repository converts every
/// [ServerException] into a [Failure], so cubits never touch Dio types.
class Failure implements Exception {
  final String message;

  const Failure(this.message);

  @override
  String toString() => message;
}