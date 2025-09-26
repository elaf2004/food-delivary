import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:food_delivery/features/auth/repo/api_auth.dart';
import 'package:meta/meta.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(const AuthInitial()) {
    on<LoginEvent>(_onLogin);
    on<RegisterEvent>(_onRegister);
  }

  Future<void> _onLogin(LoginEvent e, Emitter<AuthState> emit) async {
    emit(const AuthLoading());
    try {
      final user = await ApiAuth.login(email: e.email, password: e.password);
      emit(AuthSuccess(user.token));
    } catch (err) {
      emit(AuthFailure(err.toString()));
    }
  }

  Future<void> _onRegister(RegisterEvent e, Emitter<AuthState> emit) async {
    emit(const AuthLoading());
    try {
      final user = await ApiAuth.register(
        fullName: e.fullName,
        email: e.email,
        password: e.password,
        phone: '078575078',
      );
      emit(AuthSuccess(user.token));
    } catch (err) {
      emit(AuthFailure(err.toString()));
    }
  }
}
