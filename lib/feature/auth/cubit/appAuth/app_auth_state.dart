part of 'app_auth_cubit.dart';

@immutable
abstract class AppAuthState {}

class AppAuthInitial extends AppAuthState {}

class AppAuthLoading extends AppAuthState {}

class AppAuthSuccess extends AppAuthState {
  final User? user;
  AppAuthSuccess({this.user});
}

class AppAuthError extends AppAuthState {
  final String errorMessage;
  AppAuthError({required this.errorMessage});
}
