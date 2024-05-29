sealed class SplashState {}

final class SplashInitial extends SplashState {}

final class SplashLoggedState extends SplashState {}

final class SplashErrorState extends SplashState {
  final String error;

  SplashErrorState({required this.error});
}
