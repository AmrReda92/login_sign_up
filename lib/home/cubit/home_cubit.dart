import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:practise_auth/auth/data/model/user_model.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  /*
            UserModel  هذا الكيوبت سيكون مسؤولاً عن تلقي الـ
             LoginCubit  الذي تم جلبه عبر الـ
             HomeDataSuccess state  وإصداره ك
   */

// دالة مخصصة لتحميل بيانات المستخدم

  void loadUserData(UserModel userDataLoaded){
    emit(HomeDataSuccess(userDataLoaded));
  }


}
