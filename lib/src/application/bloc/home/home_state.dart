import 'dart:io';

import 'package:macro_global/src/application/bloc/core/base_bloc_state.dart';

class HomeState extends BaseBlocState {
  bool logoutStatus;
  List<File> imageFiles;
  bool isLoading;
  HomeState({this.logoutStatus = false, this.imageFiles = const <File>[],this.isLoading=false});
  @override
  HomeState copyWith({bool? logoutStatus, List<File>? imageFiles,bool? isLoading}) {
    return HomeState(
      logoutStatus: logoutStatus ?? this.logoutStatus,
      imageFiles: imageFiles ?? this.imageFiles,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
