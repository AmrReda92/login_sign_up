import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practise_auth/auth/data/model/user_model.dart';
import 'package:practise_auth/auth/data/repo/auth_repo.dart';
import 'package:practise_auth/auth/presentation/ui/sign_up/cubit/register_state.dart';


class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(RegisterInitial());

  register({required UserModel userModel})async{
    emit(RegisterLoading());

    try{
      final user = await AuthRepo.register(userModel: userModel);
      emit(RegisterSuccess(user));
    }catch(e){
      emit(RegisterError(e.toString()));
    }
  }
}
