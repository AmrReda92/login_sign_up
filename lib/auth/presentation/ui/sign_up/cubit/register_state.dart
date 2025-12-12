
import 'package:flutter/material.dart';
import 'package:practise_auth/auth/data/model/user_model.dart';

@immutable
sealed class RegisterState {}

final class RegisterInitial extends RegisterState {}

final class RegisterLoading extends RegisterState {}
final class RegisterSuccess extends RegisterState {
  final UserModel user ;
  RegisterSuccess(this.user);
}
final class RegisterError extends RegisterState {
  final String message ;
  RegisterError(this.message);
}
