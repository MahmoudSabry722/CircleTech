import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/datasources/auth_remote_data_source.dart';

// --- الحالات (States) ---
abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthAuthenticated extends AuthState {
  final User user;
  AuthAuthenticated(this.user);
}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}

// --- الكيوبيت (Cubit) ---
class AuthCubit extends Cubit<AuthState> {
  final AuthRemoteDataSource _remoteDataSource;

  AuthCubit(this._remoteDataSource) : super(AuthInitial());

  Future<void> loginWithGoogle() async {
    emit(AuthLoading());
    try {
      final user = await _remoteDataSource.signInWithGoogle();
      if (user != null) {
        emit(AuthAuthenticated(user));
      } else {
        // المستخدم ألغى العملية بنفسه
        emit(AuthInitial());
      }
    } catch (e) {
      emit(AuthError('فشل تسجيل الدخول بجوجل: $e'));
    }
  }

  Future<void> logout() async {
    await _remoteDataSource.signOut();
    emit(AuthInitial());
  }
}