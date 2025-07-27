import 'package:macro_global/src/application/bloc/core/base_bloc_event.dart';

class SignEvent extends BaseBlocEvent {}

class SignInit extends SignEvent {}

class SignInEvent extends SignEvent {}

class SignUpEvent extends SignEvent {}

class EmailTextChange extends SignEvent {
  String? email;
  EmailTextChange(this.email);
}

class UserNameChange extends SignEvent {
  String? userName;
  UserNameChange(this.userName);
}

class PasswordTextChange extends SignEvent {
  String? password;
  PasswordTextChange(this.password);
}

class SignUpActive extends SignEvent {
  bool signUpState;
  SignUpActive(this.signUpState);
}
