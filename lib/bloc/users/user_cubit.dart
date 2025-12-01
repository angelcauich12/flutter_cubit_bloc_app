import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/user.dart';

part 'user_state.dart';

class UsersCubit extends Cubit<UserState> {
  UsersCubit() : super(UserInitial());

  void setUser(User user) {
    emit(UserLoaded(user));
  }

  changeAge(int age) {
    if (state is UserLoaded) {
      final currentState = state as UserLoaded;
      final updatedUser = currentState.user.copyWith(age: age);
      emit(UserLoaded(updatedUser));
    }
  }

  addProfession(String profession) {
    if (state is UserLoaded) {
      final currentState = state as UserLoaded;
      final updatedProfessions = List<String>.from(currentState.user.professions)..add(profession);
      final updatedUser = currentState.user.copyWith(professions: updatedProfessions);
      emit(UserLoaded(updatedUser));
    }
  }


  clearUser() {
    emit(UserInitial());
  }

}
