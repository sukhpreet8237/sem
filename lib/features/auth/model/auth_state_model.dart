class AuthState {
  final bool loading;
  final bool obscurePassword;
  final bool rememberMe;

  const AuthState({
    this.loading = false,
    this.obscurePassword = true,
    this.rememberMe = false,
  });

  AuthState copyWith({
    bool? loading,
    bool? obscurePassword,
    bool? rememberMe,
  }) {
    return AuthState(
      loading: loading ?? this.loading,
      obscurePassword:
      obscurePassword ?? this.obscurePassword,
      rememberMe: rememberMe ?? this.rememberMe,
    );
  }
}