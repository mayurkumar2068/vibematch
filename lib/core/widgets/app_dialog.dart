import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/core/theme/app_colors.dart';

/// Shared success / error dialogs using [AwesomeDialog].
abstract final class AppDialog {
  AppDialog._();

  static void success({
    BuildContext? context,
    required String title,
    String? message,
    String btnText = 'OK',
    VoidCallback? onOk,
    bool dismissOnTouchOutside = true,
  }) {
    _show(
      context: context,
      dialogType: DialogType.success,
      title: title,
      message: message,
      btnText: btnText,
      btnColor: AppColors.success,
      onOk: onOk,
      dismissOnTouchOutside: dismissOnTouchOutside,
    );
  }

  static void error({
    BuildContext? context,
    required String title,
    String? message,
    String btnText = 'OK',
    VoidCallback? onOk,
    bool dismissOnTouchOutside = true,
  }) {
    _show(
      context: context,
      dialogType: DialogType.error,
      title: title,
      message: message,
      btnText: btnText,
      btnColor: AppColors.destructive,
      onOk: onOk,
      dismissOnTouchOutside: dismissOnTouchOutside,
    );
  }

  static void _show({
    BuildContext? context,
    required DialogType dialogType,
    required String title,
    String? message,
    required String btnText,
    required Color btnColor,
    VoidCallback? onOk,
    required bool dismissOnTouchOutside,
  }) {
    final ctx = context ?? Get.context;
    if (ctx == null || !ctx.mounted) return;

    AwesomeDialog(
      context: ctx,
      useRootNavigator: true,
      dialogType: dialogType,
      animType: AnimType.scale,
      title: title,
      titleTextStyle: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.foreground,
      ),
      desc: message,
      descTextStyle: const TextStyle(
        fontSize: 14,
        color: AppColors.mutedForeground,
        height: 1.4,
      ),
      btnOkText: btnText,
      btnOkColor: btnColor,
      btnOkOnPress: onOk ?? () {},
      dismissOnTouchOutside: dismissOnTouchOutside,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    ).show();
  }
}
