import 'package:macro_global/src/application/bloc/core/process_state.dart';

abstract class BaseBlocState {
  ProcessState processState = ProcessState.initial();
  bool isInitCompleted = false;
  bool canPop = true;

  /// [copyWith] method used to copy current state with another field
  BaseBlocState copyWith();
}
