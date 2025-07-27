import 'package:flutter/material.dart';
import 'package:macro_global/generated/l10n.dart';
import 'package:macro_global/src/presentation/widget/dialog/app_dialog.dart';
import 'package:macro_global/src/utils/string_utils.dart';

abstract class BaseState<T extends StatefulWidget> extends State<T> {
  void focusChange(
    BuildContext context,
    FocusNode? currentFocus,
    FocusNode nextFocus,
  ) {
    currentFocus?.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);
  }

  void showMessage(String? message, {Duration? time, SnackBarAction? action}) {
    if (message == null) return;

    // Find the Scaffold in the Widget tree and use it to show a SnackBar!
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        action: action,
        duration: time ?? const Duration(seconds: 2),
      ),
    );
  }

  void showMessageDialog(String value) {
    if (StringUtils.isNotNullAndEmpty(value) && context.mounted) {
      openAppDialog(
        context,
        title: value,
        positiveButtonText: S.current.btnOk.toUpperCase(),
      );
    }
  }
}
