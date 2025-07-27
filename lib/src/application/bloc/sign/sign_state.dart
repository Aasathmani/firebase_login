import 'package:macro_global/src/application/bloc/core/base_bloc_state.dart';
import 'package:macro_global/src/application/bloc/model/user_model.dart';
import 'package:macro_global/src/application/bloc/sign/sign_bloc.dart';

class SignState extends BaseBlocState {
  String? email;
  String? password;
  bool signUpStatus;
  AppUser? appUser;
  NavigationPage navigationPage;
  bool isLoading;
  String? userName;

  SignState({
    this.email,
    this.password,
    this.signUpStatus = false,
    this.appUser,
    this.navigationPage = NavigationPage.none,
    this.isLoading = false,
    this.userName,
  });
  @override
  SignState copyWith({
    String? email,
    String? password,
    bool? signUpStatus,
    AppUser? appUser,
    NavigationPage? navigationPage,
    bool? isLoading,
    String? userName,
  }) {
    return SignState(
      email: email ?? this.email,
      password: password ?? this.password,
      signUpStatus: signUpStatus ?? this.signUpStatus,
      appUser: appUser ?? this.appUser,
      navigationPage: navigationPage ?? this.navigationPage,
      isLoading: isLoading ?? this.isLoading,
      userName: userName ?? this.userName,
    );
  }
}
