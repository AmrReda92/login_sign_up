import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practise_auth/home/cubit/home_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          toolbarHeight: 60,
          backgroundColor: Colors.green,
          title: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              String userName = "user";
              if(state is HomeDataSuccess){
                userName = state.user.name ?? "user";
              }
              return Column(
                children: [
                  Text("Welcome"),
                  SizedBox(height: 2,),
                  Text(userName)
                ],
              );
            },
          )

      ),
    );
  }
}
