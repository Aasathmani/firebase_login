import 'package:bloc/bloc.dart';
import 'package:macro_global/src/application/bloc/splash/splash_event.dart';
import 'package:macro_global/src/application/bloc/splash/splash_state.dart';
import 'package:macro_global/src/data/auth/auth_repository.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  AuthRepository? authRepository;
  SplashBloc({required this.authRepository}) : super(SplashState()) {
    on<SplashInit>((event, emit) async {
      await Future.delayed(const Duration(seconds: 2));
      final user = await authRepository!.getUserFromSharedPrefs();
      if (user != null) {
        emit(state.copyWith(navigationPage: NavigationPage.home));
        return;
      }else {
        emit(state.copyWith(navigationPage: NavigationPage.sign));
      }
    });
    add(SplashInit());
  }
}

enum NavigationPage { sign, home, none }
