import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../utils/consts/colors/colors.dart';
import '../../auth/login/screen/login_screen.dart';
import '../../dashboard/dashboard_screen.dart';
import '../bloc/splash_bloc.dart';
import '../widgets/custom_splash_image.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  late final SplashBloc splashBloc;

  @override
  void initState() {
    super.initState();
    splashBloc = SplashBloc();
    splashBloc.add(StartSplashTimer());
  }

  @override
  void dispose() {
    splashBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SplashBloc, SplashState>(
      bloc: splashBloc,
      listener: (context, state) {
        if (state is SplashCompleted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => state.isLoggedIn
                  ? const DashboardScreen()
                  : const LoginScreen(),
            ),
          );

          // Navigator.pushReplacement(
          //   context,
          //   MaterialPageRoute(
          //     builder: (context) => LoginScreen(),
          //   ),
          // );

        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: appBackgroundThemColor,
          appBar: AppBar(
            toolbarHeight: 0.h,
            automaticallyImplyLeading: false,
            backgroundColor: appBackgroundThemColor,
            elevation: 0,
            titleSpacing: 0,
          ),
          body: Stack(
            children: [
              Positioned.fill(
                child: Column(
                  children: [
                    SizedBox(height: 50.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomSplashImage(
                          imagePath: "assets/images/splash_img/img_4.png",
                          offset: Offset(-40.w, 0),
                          gradient: linearGradient1,
                        ),

                        CustomSplashImage(
                          imagePath: "assets/images/splash_img/img_3.png",
                          offset: Offset(40.w, 0),
                          gradient: linearGradient1,
                        ),

                      ],
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        CustomSplashImage(
                          imagePath: "assets/images/splash_img/img_1.png",
                          offset: Offset(-80.w, 0),
                          gradient: linearGradient1,
                        ),

                        CustomSplashImage(
                          imagePath: "assets/images/splash_img/img_2.png",
                          offset: Offset(80.w, 0),
                          gradient: linearGradient1,
                        ),

                      ],

                    ),
                    SizedBox(height: 10.h),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomSplashImage(
                          imagePath: "assets/images/splash_img/group_img1.png",
                          offset: Offset(-80.w, 0),
                          gradient: linearGradient1,
                        ),

                        CustomSplashImage(
                          imagePath: "assets/images/splash_img/group_img3.png",
                          offset: Offset(80.w, 0),
                          gradient: linearGradient1,
                        ),

                      ],
                    ),
                  ],
                ),
              ),

              Positioned(
                top: 280.h,
                left: 0,
                right: 0,
                child: Column(
                  children: [

                    Container(
                      width: 180.w,
                      height: 180.h,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                              "assets/images/splash_img/logo.png"),
                          fit: BoxFit.contain,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),

                    SizedBox(height: 20.h),

                    Container(
                      width: 180.w,
                      height: 265.h,
                      child: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.asset(
                              "assets/images/splash_img/group_img2.png",
                              width: 180.w,
                              height: 243.h,
                              fit: BoxFit.cover,
                            ),
                          ),

                          Container(
                            width: 180.w,
                            height: 243.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              gradient: linearGradient1,
                            ),
                          ),
                        ],
                      ),
                    )

                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}