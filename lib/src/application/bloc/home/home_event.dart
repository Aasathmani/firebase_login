import 'package:macro_global/src/application/bloc/core/base_bloc_event.dart';

class HomeEvent extends BaseBlocEvent {}

class HomeInit extends HomeEvent {}

class LogOutEvent extends HomeEvent {}

class PickImageEvent extends HomeEvent {}

class DeleteImage extends HomeEvent {
  int index;
  DeleteImage(this.index);
}

class DeleteAllImages extends HomeEvent {}
