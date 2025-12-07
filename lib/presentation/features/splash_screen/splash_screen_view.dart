// import 'package:bravoo/presentation/features/signup/signup_view.dart';
// import 'package:bravoo/presentation/shared/app_asset_image.dart';
// import 'package:bravoo/router/app_route.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:go_router/go_router.dart';

// class SplashScreenView extends StatefulWidget {
//   static const route = AppRoute(path: '/splash', name: 'splash');

//   const SplashScreenView({super.key});

//   @override
//   State<SplashScreenView> createState() => _SplashScreenViewState();
// }

// class _SplashScreenViewState extends State<SplashScreenView>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _animation;

//   @override
//   void initState() {
//     super.initState();

//     _controller = AnimationController(
//       duration: const Duration(milliseconds: 800),
//       vsync: this,
//     );

//     _animation = Tween<double>(
//       begin: 0,
//       end: -30,
//     ).animate(CurvedAnimation(parent: _controller, curve: Curves.bounceOut));

//     _controller.repeat(reverse: true);

//     Future.delayed(const Duration(seconds: 5), () {
//       context.pushNamed(SignUpView.route.name);
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           Positioned.fill(
//             child: SvgPicture.asset(
//               AppAssetImage.splashBackground,
//               fit: BoxFit.cover,
//             ),
//           ),
//           Center(
//             child: AnimatedBuilder(
//               animation: _animation,
//               builder: (context, child) {
//                 return Transform.translate(
//                   offset: Offset(0, _animation.value),
//                   child: Image.asset('assets/images/pngs/splash_icon.png'),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:bravoo/presentation/features/signup/signup_view.dart';
import 'package:bravoo/presentation/shared/app_asset_image.dart';
import 'package:bravoo/router/app_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class SplashScreenView extends StatefulWidget {
  static const route = AppRoute(path: '/splash', name: 'splash');

  const SplashScreenView({super.key});

  @override
  State<SplashScreenView> createState() => _SplashScreenViewState();
}

class _SplashScreenViewState extends State<SplashScreenView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _animation = Tween<double>(
      begin: 0.8,
      end: 1.2,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    Future.delayed(const Duration(seconds: 5), () {
      context.pushNamed(SignUpView.route.name);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: SvgPicture.asset(
              AppAssetImage.splashBackground,
              fit: BoxFit.cover,
            ),
          ),
          Center(
            child: ScaleTransition(
              scale: _animation,
              child: SvgPicture.asset(
                AppAssetImage.appLogo,
                width: 99.w,
                height: 125.h,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
