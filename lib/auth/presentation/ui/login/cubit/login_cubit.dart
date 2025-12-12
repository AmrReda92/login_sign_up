import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practise_auth/auth/data/model/user_model.dart';
import 'package:practise_auth/auth/data/repo/auth_repo.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  login({required UserModel userModel})async{
    emit(LoginLoading());

    try{
    final user =  await AuthRepo.login(userModel: userModel);
      emit(LoginSuccess(user));
    }catch(e){
      emit(LoginError(e.toString()));
    }
  }
}
