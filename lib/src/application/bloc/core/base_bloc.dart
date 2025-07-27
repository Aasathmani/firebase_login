import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:macro_global/generated/l10n.dart';
import 'package:macro_global/src/application/bloc/core/process_state.dart';
import 'package:macro_global/src/utils/network_validator.dart';
import 'package:macro_global/src/utils/string_utils.dart';
import 'package:rxdart/rxdart.dart';

import 'base_bloc_event.dart';
import 'base_bloc_state.dart';

abstract class BaseBloc<
    Event extends BaseBlocEvent,
    State extends BaseBlocState,
    UIEvent extends BaseUIEvent> extends Bloc<Event, State> {
  final _event = PublishSubject<UIEvent>();
  final _message = PublishSubject<String>();
  final _dialogMessage = PublishSubject<String>();
  final _noNetworkError = PublishSubject<void>();
  bool _isDisposed = false;

  BaseBloc(super.initialState);

  Stream<UIEvent> get eventStream => _event;

  UIEvent get getEvent;

  void publish(UIEvent event) {
    if (!_event.isClosed) _event.add(event);
  }

  Stream<String> get message => _message;

  Stream<String> get dialogMessage => _dialogMessage;

  void showMessage(String? message) {
    if (!_message.isClosed && StringUtils.isNotNullAndEmpty(message)) {
      _message.add(message!);
    }
  }

  void showMessageDialog(String? message) {
    if (!_dialogMessage.isClosed && StringUtils.isNotNullAndEmpty(message)) {
      _dialogMessage.add(message!);
    }
  }

  Stream<void> get noNetworkError => _noNetworkError;

  bool get isDisposed => _isDisposed;

  void dispose() {
    _event.close();
    _message.close();
    _dialogMessage.close();
    _noNetworkError.close();
    _isDisposed = true;
  }

  Future<void> handleAPICall(
    NetworkValidator networkValidator,
    Future Function() fun, {
    Function(Object, StackTrace)? onError,
    String? errorMessage,
    bool isNetworkCheckNeeded = true,
  }) async {
    try {
      if (isNetworkCheckNeeded) {
        await networkValidator.validateNetworkReachability();
      }
      await fun();
    } catch (e, s) {
      if (e is NoNetworkException) {
        showMessage(S.current.labelNoNetworkAvailable);
      } else if (e is APIFailedException) {
        showMessage(e.message);
      } else {
        showMessage(errorMessage ?? S.current.labelSomethingWentWrong);
      }
      onError?.call(e, s);
    }
  }

  void handleAPIException(
    Emitter<BaseBlocState> emit,
    BaseBlocState state,
    Object e,
  ) {
    emit(
      state
        ..isInitCompleted = true
        ..processState = e is NoNetworkException
            ? ProcessState.noNetwork()
            : ProcessState.completed(),
    );
  }
}

abstract class BaseUIEvent {}
