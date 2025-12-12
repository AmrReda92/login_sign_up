part of 'login_cubit.dart';

@immutable
sealed class LoginState {}

final class LoginInitial extends LoginState {}

final class LoginLoading extends LoginState {}

/*
 بدل ما نقول العملية نجحت فقط
  constructor احنا بنشيل معانا بيانات المتسخدم ال اتسجل و نبعته في
 */
final class LoginSuccess extends LoginState {
  final UserModel user ;
  LoginSuccess(this.user);
}
final class LoginError extends LoginState {
  final String message;
  LoginError(this.message);
}
