import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:vibematch/core/constants/app_strings.dart';
import 'package:vibematch/feature/splash/presentation/splash_view.dart';

void main() {
  testWidgets('splash shows app name and tagline', (tester) async {
    await tester.pumpWidget(
      const GetMaterialApp(home: SplashView()),
    );
    await tester.pump(const Duration(seconds: 2));

    expect(find.text(AppStrings.appName), findsOneWidget);
    expect(find.text(AppStrings.splashTagline), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    Get.reset();
  });
}
