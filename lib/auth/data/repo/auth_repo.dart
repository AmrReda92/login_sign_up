// repo يجيب الداتا من الداتا ريسورس

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:practise_auth/auth/data/model/user_model.dart';

class AuthRepo{
 static register({required UserModel userModel})async{
    try {
      final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: userModel.email,
        password: userModel.password!,
      );
 /*
         مباشرة  userModel  إذا حاولنا استخدام الكائن الأصلي
         Null  وهي ب   userModel.toJson()  الموجوده في uid  سنستخدم قيمة
      وهذا غير صحيح "uid": null  بالشكل  field uid on firbase  النتيجة : سيتم حفظ

      userWithUid.toJson() نضمن أن الكائن الذي ندعوه   UserMode من  userWithUid  بإنشاء نسخة جديدة
      المستخدم الذي قام بالدخول uid  يمتلك الان
  */

      // الجديدة uid قيمة
      final String uid = credential.user!.uid ;
      final UserModel userWithUid = UserModel(
          email: userModel.email,
          name: userModel.name,
          uid:uid
      );

      FirebaseFirestore.instance.collection("Users").
     doc(credential.user!.uid).set(userWithUid.toJson());
      return userWithUid ;

    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        throw('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        throw('The account already exists for that email.');
      }

    } catch (e) {
      throw e.toString();
    }
  }

  static Future<UserModel> login({required UserModel userModel})async{
    try {
     final credential =  await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: userModel.email,
          password: userModel.password!
      );


     // للمستخدم fields الذي تم تخزينه في uid
     final uid = credential.user!.uid ;

     //  Map جلب بيانات المستخدم في صورة
     final userDoc = await FirebaseFirestore.instance
         .collection("Users").doc(uid).get();

     if(userDoc.exists){
       final Map<String,dynamic> userData = userDoc.data()!;
       return UserModel.fromJson(userData);
     }else{
       throw ("user is not in firebase data");
     }


    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        throw('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        throw('Wrong password provided for that user.');
      }
      else{
        throw (e.message?? "auth error");
      }
    } catch(e){
      throw e.toString();
    }

  }
}