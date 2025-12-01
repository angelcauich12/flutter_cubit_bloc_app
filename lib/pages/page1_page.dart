import 'package:cubit_and_bloc_app/bloc/users/user_cubit.dart';
import 'package:cubit_and_bloc_app/models/user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Page1Page extends StatelessWidget {
  const Page1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
              icon: const Icon(Icons.logout_rounded),
              onPressed: () => context.read<UsersCubit>().clearUser())
        ],
        backgroundColor: Colors.blue,
        title: const Text('Page 1'),
      ),
      body: const _BodyScaffold(),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, 'page2'),
        child: const Icon(Icons.arrow_forward_ios_rounded),
      ),
    );
  }
}

class _BodyScaffold extends StatelessWidget {
  const _BodyScaffold();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UsersCubit, UserState>(builder: (_, state) {
      switch (state) {
        case UserInitial():
          return const Center(child: Text('No hay usuario seleccionado'));

        case UserLoaded():
          return UserInformation(user: state.user);

        default:
          return const Center(child: CircularProgressIndicator());
      }
    }

        // if (state is UserInitial) {
        //   return const Center(child: Text('No hay usuario seleccionado'));
        // } else if (state is UserLoaded) {
        //   return UserInformation(user: state.user);
        // }
        // return const Center(child: CircularProgressIndicator());
        );
  }
}

class UserInformation extends StatelessWidget {
  final User user;

  const UserInformation({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('General',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const Divider(),
          ListTile(
            title: Text('Name: ${user.name}'),
          ),
          ListTile(
            title: Text('Edad: ${user.age}'),
          ),
          const Text('Professions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const Divider(),
          ...user.professions
              .map((profession) => ListTile(title: Text(profession)))
              .toList()
        ]),
      ),
    );
  }
}
