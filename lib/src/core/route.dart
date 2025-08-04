import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:macro_global/src/application/bloc/splash/splash_bloc.dart';
import 'package:macro_global/src/application/bloc/core/bloc_provider.dart';
import 'package:macro_global/src/presentation/home/home_page.dart';
import 'package:macro_global/src/presentation/splash/splash_page.dart';

import '../presentation/sign_page/sign_page.dart';
import '../presentation/video_player/video_player_page.dart';

final Map<String, Widget Function(BuildContext context)> routes = {
  SplashPage.route: (_) => BlocProvider(
    create: (context) => provideSplashBloc(),
    child: SplashPage(),
  ),
  SignPage.route: (_) =>
      BlocProvider(create: (context) => provideSignBloc(), child: SignPage()),
  HomePage.route: (_) =>
      BlocProvider(create: (context) => provideHomeBloc(), child: HomePage()),
  VideoPlayerPage.route: (_)=>BlocProvider(create: (context) => provideVideoPlayerBloc(), child: VideoPlayerPage()),
};

Route<dynamic>? generatedRoutes(RouteSettings settings) {
  final uri = Uri.parse(settings.name ?? '');

  // switch (uri.path) {
  //   case Spla.route:
  //     if (settings.arguments != null && settings.arguments is WebViewArgument) {
  //       return _getWebViewRoute(
  //         settings,
  //         settings.arguments! as WebViewArgument,
  //       );
  //     }
  // }
  return null;
}
