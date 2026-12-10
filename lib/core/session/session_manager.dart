/// Keeps the logged-in user's JWT in memory for the app session.
/// (To survive app restarts, back this with shared_preferences /
/// flutter_secure_storage later - nothing else has to change.)
class SessionManager {
  String? _token;

  String? get token => _token;
  bool get isLoggedIn => _token != null && _token!.isNotEmpty;

  void saveToken(String? token) => _token = token;
  void clear() => _token = null;
}