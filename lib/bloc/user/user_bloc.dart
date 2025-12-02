import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../models/user.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  UserBloc() : super(const UserInitialState()) {
    on<ActivateUser>((event, emit) => emit(UserSetState(event.user)));

    on<ChangeUserAge>((event, emit) {
      if (!state.existUser) return;

      emit(UserSetState(state.user!.copyWith(age: event.newAge)));
    });

    on<AddProfession>((event, emit) {
      if (!state.existUser) return;

      final updatedProfessions = List<String>.from(state.user!.professions)
        ..add(event.profession);

      emit(UserSetState(state.user!.copyWith(professions: updatedProfessions)));
    });

    on<DeleteUser>((event, emit) => emit(const UserInitialState()));
  }
}
