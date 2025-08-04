import 'package:macro_global/src/application/bloc/home/home_bloc.dart';
import 'package:macro_global/src/application/bloc/sign/sign_bloc.dart';
import 'package:macro_global/src/application/bloc/splash/splash_bloc.dart';
import 'package:macro_global/src/application/bloc/video_player/video_player_bloc.dart';
import 'package:macro_global/src/core/repository_provider.dart';

SignBloc provideSignBloc() {
  return SignBloc(authRepository: provideAuthRepository());
}

SplashBloc provideSplashBloc() {
  return SplashBloc(authRepository: provideAuthRepository());
}

HomeBloc provideHomeBloc() {
  return HomeBloc(
    homeRepository: provideHomeRepository(),
    authRepository: provideAuthRepository(),
  );
}

VideoPlayerBloc provideVideoPlayerBloc(){
  return VideoPlayerBloc();
}
