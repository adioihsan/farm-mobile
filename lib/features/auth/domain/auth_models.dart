class LoginResult {
  final String accessToken;
  final String? refreshToken;

  LoginResult({required this.accessToken, this.refreshToken});
}

class AuthState {
  final String? accessToken;
  final String? refreshToken;

  const AuthState({this.accessToken, this.refreshToken});

  bool get isAuthenticated => accessToken != null && accessToken!.isNotEmpty;

  AuthState copyWith({String? accessToken, String? refreshToken}) {
    return AuthState(
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
    );
  }
}
