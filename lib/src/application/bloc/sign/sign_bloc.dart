import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:macro_global/generated/l10n.dart';
import 'package:macro_global/src/application/bloc/core/base_bloc.dart';
import 'package:macro_global/src/application/bloc/sign/sign_event.dart';
import 'package:macro_global/src/application/bloc/sign/sign_state.dart';
import 'package:macro_global/src/data/auth/auth_repository.dart';
import 'package:macro_global/src/utils/regex_util.dart';

class SignBloc extends BaseBloc<SignEvent, SignState, SignUIEvent> {
  final AuthRepository authRepository;
  SignBloc({required this.authRepository}) : super(SignState()) {
    on<SignInit>((event, emit) {
      emit(state.copyWith());
    });
    on<UserNameChange>((event, emit) {
      emit(state.copyWith(userName: event.userName));
    });
    on<EmailTextChange>((event, emit) {
      emit(state.copyWith(email: event.email));
    });
    on<PasswordTextChange>((event, emit) {
      emit(state.copyWith(password: event.password));
    });
    on<SignInEvent>((event, emit) async {
      await signInEvent(event, emit);
    });
    on<SignUpEvent>((event, emit) async {
      await signUpEvent(event, emit);
    });
    on<SignUpActive>((event, emit) {
      emit(state.copyWith(signUpStatus: !event.signUpState));
    });
    add(SignInit());
  }

  Future<void> signInEvent(SignInEvent event, Emitter<SignState> emit) async {
    try {
      if (!isValid()) {
        return;
      }
      emit(state.copyWith(isLoading: true));
      final response = await authRepository.getSignIn(
        state.email!,
        state.password!,
      );
      if (response != null) {
        authRepository.saveUserToSharedPrefs(response);
        emit(
          state.copyWith(navigationPage: NavigationPage.home, isLoading: false),
        );
        return;
      } else {
        emit(
          state.copyWith(navigationPage: NavigationPage.none, isLoading: false),
        );
        showMessage(S.current.labelSomethingWentWrong);
        return;
      }
    } catch (e) {
      emit(
        state.copyWith(navigationPage: NavigationPage.none, isLoading: false),
      );
      showMessage(e.toString());
    }
  }

  Future<void> signUpEvent(SignUpEvent event, Emitter<SignState> emit) async {
    try {
      if (!isValid()) {
        return;
      }
      emit(state.copyWith(isLoading: true));
      final response = await authRepository.getSignUp(
        state.email!,
        state.password!,
      );
      if (response != null) {
        authRepository.saveUserToSharedPrefs(response);
        emit(
          state.copyWith(navigationPage: NavigationPage.home, isLoading: false),
        );
        return;
      } else {
        emit(
          state.copyWith(navigationPage: NavigationPage.none, isLoading: false),
        );
        showMessage(S.current.labelSomethingWentWrong);
        return;
      }
    } catch (e) {
      emit(
        state.copyWith(navigationPage: NavigationPage.none, isLoading: false),
      );
      showMessage(e.toString());
    }
  }

  bool isValid() {
    if (state.signUpStatus && state.userName == null) {
      showMessage(S.current.labelPleaseEnterYourName);
      return false;
    } else if (state.email == null || state.email!.isEmpty) {
      showMessage(S.current.labelPleaseEnterYourEmail);
      return false;
    } else if (state.email != null && !RegexUtil.isEmailValid(state.email!)) {
      showMessage(S.current.labelPleaseEnterValidEmail);
      return false;
    } else if (state.password == null || state.password!.isEmpty) {
      showMessage(S.current.labelPleaseEnterYourPassword);
      return false;
    }
    return true;
  }

  @override
  SignUIEvent get getEvent => SignUIEvent();
}

enum NavigationPage { none, home }

class SignUIEvent extends BaseUIEvent {}
