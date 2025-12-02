import 'package:cubit_and_bloc_app/bloc/user/user_bloc.dart';
import 'package:cubit_and_bloc_app/models/user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Page2Page extends StatelessWidget {
  const Page2Page({super.key});

  @override
  Widget build(BuildContext context) {
    final userBloc = BlocProvider.of<UserBloc>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Page 2'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MaterialButton(
                color: Colors.blue,
                onPressed: () {
                  final newUser = User(name: 'Miguel', age: 25, professions: [
                    'Developer',
                    'Designer',
                    'Product Manager'
                  ]);

                  userBloc.add(ActivateUser(newUser));

                  // userCubit.setUser(newUser);
                },
                child: const Text('Establecer Usuario')),
            MaterialButton(
                color: Colors.blue,
                onPressed: () {
                  userBloc.add(ChangeUserAge(30));
                },
                child: const Text('Cambiar Edad')),
            MaterialButton(
                color: Colors.blue,
                onPressed: () {
                  userBloc.add(AddProfession('Nueva Profesión'));
                },
                child: const Text('Añadir Profesión')),
          ],
        ),
      ),
    );
  }
}
