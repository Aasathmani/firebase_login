import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:macro_global/generated/l10n.dart';
import 'package:macro_global/src/application/bloc/sign/sign_event.dart';
import 'package:macro_global/src/application/bloc/sign/sign_state.dart';
import 'package:macro_global/src/core/app_constants.dart';
import 'package:macro_global/src/presentation/core/theme/base_state.dart';
import 'package:macro_global/src/presentation/core/theme/colors.dart';
import 'package:macro_global/src/presentation/core/theme/text_styles.dart';
import 'package:macro_global/src/presentation/home/home_page.dart';
import 'package:macro_global/src/presentation/widget/app_button.dart';
import 'package:macro_global/src/presentation/widget/bordered_text_field.dart';

import '../../application/bloc/sign/sign_bloc.dart';

class SignPage extends StatefulWidget {
  static const route = '/sign';
  const SignPage({super.key});

  @override
  State<SignPage> createState() => _SignPageState();
}

class _SignPageState extends BaseState<SignPage> {
  SignBloc? _bloc;
  TextEditingController nameController=TextEditingController();
  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();

  @override
  void didChangeDependencies() {
    if (_bloc == null) {
      _bloc = BlocProvider.of<SignBloc>(context);
      _bloc!.message.listen((event) => showMessage(event));
      nameController.text = _bloc!.state.userName ?? '';
      emailController.text = _bloc!.state.email ?? '';
      passwordController.text = _bloc!.state.password ?? '';
    }
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: _getBodyLayout(context),
    );
  }

  Widget _getBodyLayout(BuildContext context) {
    return BlocConsumer<SignBloc, SignState>(
      listener: (context, state) {
        if (state.navigationPage == NavigationPage.home) {
          Navigator.pushReplacementNamed(context, HomePage.route);
        }
      },
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        return SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Units.kStandardPadding,
              ),
              child: Column(
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.2),
                  Image.asset(AppIcons.kMacroImage, height: 100, width: 100),
                  Padding(
                    padding: EdgeInsets.only(top: Units.kSPadding),
                    child: Text(
                      state.signUpStatus == true
                          ? S.current.labelSignUp
                          : S.current.labelLogin,
                      style: TextStyles.h3Bold(context),
                    ),
                  ),
                  if (state.signUpStatus) _getUserNameTextField(context),
                  _getEmailTextField(context),
                  _getPasswordTextField(context),
                  _getSignInButton(context, state),
                  Padding(
                    padding: EdgeInsets.only(top: Units.kSPadding),
                    child: InkWell(
                      onTap: () {
                        _bloc!.add(SignUpActive(state.signUpStatus));
                      },
                      child: Text(
                        state.signUpStatus
                            ? "Go back to login page"
                            : S.current.labelDonotHaveAnAccountCreateNewAccount,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _getUserNameTextField(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: Units.kSPadding),
          child: Text(
            S.current.labelUserName,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        BorderedTextField(
          key: Key("name"),
          controller: nameController,
          onTextChanged: (text) {
            _bloc!.add(UserNameChange(text));
          },

          prefixIcon: Icon(Icons.supervised_user_circle),
          hintText: S.current.hintEnterYourName,
          borderColor: AppColors.grey,
        ),
      ],
    );
  }

  Widget _getEmailTextField(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: Units.kSPadding),
          child: Text(
            S.current.labelEmail,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        BorderedTextField(
          key: Key("email"),
          controller: emailController,
          onTextChanged: (text) {
            _bloc!.add(EmailTextChange(text));
          },
          prefixIcon: Icon(Icons.email_rounded),
          hintText: S.current.hintEnterYourEmail,
          borderColor: AppColors.grey,
        ),
      ],
    );
  }

  Widget _getPasswordTextField(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: Units.kSPadding),
          child: Text(
            S.current.labelPassword,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        BorderedTextField(
          key: Key("password"),
          controller: passwordController,
          onTextChanged: (text) {
            _bloc!.add(PasswordTextChange(text));
          },
          obscureText: true,
          maxLines: 1,
          prefixIcon: Icon(Icons.password),
          hintText: S.current.hintEnterYourPassword,
          borderColor: AppColors.grey,
        ),
      ],
    );
  }

  Widget _getSignInButton(BuildContext context, SignState state) {
    return Padding(
      padding: const EdgeInsets.only(top: Units.kXXXLPadding),
      child: AppButton(
        onTap: () {
          if (state.signUpStatus) {
            _bloc!.add(SignUpEvent());
          } else {
            _bloc!.add(SignInEvent());
          }
        },
        label: state.signUpStatus
            ? S.current.labelSignUp
            : S.current.labelLogin,
        color: AppColors.darkRed,
      ),
    );
  }
}
