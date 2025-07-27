// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `en`
  String get _locale {
    return Intl.message('en', name: '_locale', desc: '', args: []);
  }

  /// `Email`
  String get labelEmail {
    return Intl.message('Email', name: 'labelEmail', desc: '', args: []);
  }

  /// `Please enter your email`
  String get labelPleaseEnterYourEmail {
    return Intl.message(
      'Please enter your email',
      name: 'labelPleaseEnterYourEmail',
      desc: '',
      args: [],
    );
  }

  /// `No connection`
  String get labelNoConnection {
    return Intl.message(
      'No connection',
      name: 'labelNoConnection',
      desc: '',
      args: [],
    );
  }

  /// `Please check your internet connection`
  String get labelPleaseCheckYourInternetConnection {
    return Intl.message(
      'Please check your internet connection',
      name: 'labelPleaseCheckYourInternetConnection',
      desc: '',
      args: [],
    );
  }

  /// `No data`
  String get labelNoData {
    return Intl.message('No data', name: 'labelNoData', desc: '', args: []);
  }

  /// `No network available`
  String get labelNoNetworkAvailable {
    return Intl.message(
      'No network available',
      name: 'labelNoNetworkAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong`
  String get labelSomethingWentWrong {
    return Intl.message(
      'Something went wrong',
      name: 'labelSomethingWentWrong',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get labelPassword {
    return Intl.message('Password', name: 'labelPassword', desc: '', args: []);
  }

  /// `Please enter your password`
  String get labelPleaseEnterYourPassword {
    return Intl.message(
      'Please enter your password',
      name: 'labelPleaseEnterYourPassword',
      desc: '',
      args: [],
    );
  }

  /// `Ok`
  String get btnOk {
    return Intl.message('Ok', name: 'btnOk', desc: '', args: []);
  }

  /// `SignIn`
  String get labelSignIn {
    return Intl.message('SignIn', name: 'labelSignIn', desc: '', args: []);
  }

  /// `Login`
  String get labelLogin {
    return Intl.message('Login', name: 'labelLogin', desc: '', args: []);
  }

  /// `Please enter valid email`
  String get labelPleaseEnterValidEmail {
    return Intl.message(
      'Please enter valid email',
      name: 'labelPleaseEnterValidEmail',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account. Create new account?`
  String get labelDonotHaveAnAccountCreateNewAccount {
    return Intl.message(
      'Don\'t have an account. Create new account?',
      name: 'labelDonotHaveAnAccountCreateNewAccount',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get labelSignUp {
    return Intl.message('Sign Up', name: 'labelSignUp', desc: '', args: []);
  }

  /// `User name`
  String get labelUserName {
    return Intl.message('User name', name: 'labelUserName', desc: '', args: []);
  }

  /// `Enter your name`
  String get hintEnterYourName {
    return Intl.message(
      'Enter your name',
      name: 'hintEnterYourName',
      desc: '',
      args: [],
    );
  }

  /// `Enter your email`
  String get hintEnterYourEmail {
    return Intl.message(
      'Enter your email',
      name: 'hintEnterYourEmail',
      desc: '',
      args: [],
    );
  }

  /// `Enter your password`
  String get hintEnterYourPassword {
    return Intl.message(
      'Enter your password',
      name: 'hintEnterYourPassword',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get labelLogout {
    return Intl.message('Logout', name: 'labelLogout', desc: '', args: []);
  }

  /// `Are you sure you want to logout?`
  String get labelLogoutConfirmation {
    return Intl.message(
      'Are you sure you want to logout?',
      name: 'labelLogoutConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `Yes`
  String get labelYes {
    return Intl.message('Yes', name: 'labelYes', desc: '', args: []);
  }

  /// `No`
  String get labelNo {
    return Intl.message('No', name: 'labelNo', desc: '', args: []);
  }

  /// `Files`
  String get labelFiles {
    return Intl.message('Files', name: 'labelFiles', desc: '', args: []);
  }

  /// `No images added.`
  String get labelNoImagesAdded {
    return Intl.message(
      'No images added.',
      name: 'labelNoImagesAdded',
      desc: '',
      args: [],
    );
  }

  /// `Delete confirmation`
  String get labelDeleteConfirmation {
    return Intl.message(
      'Delete confirmation',
      name: 'labelDeleteConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure want to delete the image?`
  String get labelAreYouSureWantToDeleteTheImage {
    return Intl.message(
      'Are you sure want to delete the image?',
      name: 'labelAreYouSureWantToDeleteTheImage',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your name`
  String get labelPleaseEnterYourName {
    return Intl.message(
      'Please enter your name',
      name: 'labelPleaseEnterYourName',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[Locale.fromSubtags(languageCode: 'en')];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
