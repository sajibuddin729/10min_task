import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'constants/app_constants.dart';
import 'helpers/all_routes.dart';
import 'welcome_screen.dart';

final class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(kSplashMinDuration, () {
      if (mounted) context.go(Routes.notices);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const WelcomeScreen();
}
