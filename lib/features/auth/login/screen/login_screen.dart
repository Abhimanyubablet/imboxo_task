// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:imboxo/features/dashboard/dashboard_screen.dart';
//
// import '../../../../common/custom_textfield/custom_textfield.dart';
// import '../../../../utils/consts/colors/colors.dart';
// import '../../regester/screen/register_screen.dart';
//
// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: appBackgroundThemColor,
//       appBar: AppBar(
//         toolbarHeight: 0.h,
//         automaticallyImplyLeading: false,
//         backgroundColor: appBackgroundThemColor,
//         elevation: 0,
//         titleSpacing: 0,
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//
//             Center(
//               child: Container(
//                 width: 180.w,
//                 height: 180.h,
//                 decoration: BoxDecoration(
//                   image: DecorationImage(
//                     image: AssetImage(
//                         "assets/images/splash_img/logo.png"),
//                     fit: BoxFit.contain,
//                   ),
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//               ),
//             ),
//
//
//             SizedBox(
//               height: 50.h,
//             ),
//
//             // Container(
//             //   margin: EdgeInsets.only(left: 30,right: 30),
//             //   child: TextField(
//             //     textAlign: TextAlign.center,
//             //     style: TextStyle(
//             //       color: Colors.white,
//             //       fontSize: 16,
//             //       fontWeight: FontWeight.w500,
//             //     ),
//             //     decoration: InputDecoration(
//             //       hintText: "Email Id",
//             //       hintStyle: TextStyle(
//             //         color: Colors.grey,
//             //         fontSize: 16,
//             //         fontWeight: FontWeight.w500
//             //       ),
//             //       border: UnderlineInputBorder(
//             //         borderSide: BorderSide(color: Colors.grey),
//             //       ),
//             //       enabledBorder: UnderlineInputBorder(
//             //         borderSide: BorderSide(color: Colors.grey),
//             //       ),
//             //       focusedBorder: UnderlineInputBorder(
//             //         borderSide: BorderSide(color: Colors.grey, width: 1),
//             //       ),
//             //     ),
//             //   )
//             // )
//
//             CustomTextField(
//               // controller: emailController,
//               hintText: "Email Id",
//             ),
//
//             SizedBox(height: 10.h,),
//
//             CustomTextField(
//               // controller: passwordController,
//               hintText: "Password",
//             ),
//
//             SizedBox(height: 20.h,),
//
//             Text(
//               "Forgot Password?",
//               style: TextStyle(
//                 fontWeight: FontWeight.w700,
//                 color: customTextFieldTextColor
//               ),
//             ),
//
//             SizedBox(height: 20.h,),
//
//             Container(
//               padding: const EdgeInsets.only(left: 120, right: 120),
//               width: double.infinity,
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(vertical: 16),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(30),
//                   ),
//                   backgroundColor: Colors.transparent,
//                   foregroundColor: Colors.white,
//                   shadowColor: Colors.transparent,
//                 ).copyWith(
//                   backgroundColor: MaterialStateProperty.all(Colors.transparent),
//                   elevation: MaterialStateProperty.all(0),
//                 ),
//                 onPressed: () {
//                   Navigator.push(context, MaterialPageRoute(builder: (context) => DashboardScreen(),));
//                 },
//                 child: Ink(
//                   decoration: BoxDecoration(
//                     color: customTextFieldButtonColor,
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Container(
//                     padding: EdgeInsets.all(15),
//                     alignment: Alignment.center,
//                     child: const Text(
//                       "Login",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w700
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//
//
//             SizedBox(height: 20.h,),
//
//             Center(
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     "Don't have an account?",
//                     style: TextStyle(
//                         fontWeight: FontWeight.w400,
//                         color: customTextFieldBorderColor
//                     ),
//                   ),
//                   GestureDetector(
//                     onTap: (){
//                         Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterScreen(),));
//                     },
//                     child: Text(
//                       " Register",
//                       style: TextStyle(
//                           fontWeight: FontWeight.w700,
//                           color: customTextFieldButtonColor
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//
//           ],
//         ),
//       ),
//     );
//   }
// }






import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:imboxo/features/dashboard/dashboard_screen.dart';
import '../../regester/screen/register_screen.dart';

import '../../../../common/custom_textfield/custom_textfield.dart';
import '../../../../utils/consts/colors/colors.dart';
import '../bloc/login_bloc.dart';
import '../services_controller/login_service_controller.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final LoginBloc loginBloc;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loginBloc = LoginBloc(LoginController());
  }

  @override
  void dispose() {
    loginBloc.close();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc, LoginState>(
      bloc: loginBloc,
      listener: (context, state) {
        if (state.isSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Login Successful")),
          );
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const DashboardScreen()),
          );
        } else if (state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage!)),
          );
        }
      },
      child: Scaffold(
        backgroundColor: appBackgroundThemColor,
        appBar: AppBar(
          toolbarHeight: 0.h,
          automaticallyImplyLeading: false,
          backgroundColor: appBackgroundThemColor,
          elevation: 0,
          titleSpacing: 0,
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 50.h),
              Center(
                child: Container(
                  width: 180.w,
                  height: 180.h,
                  decoration: BoxDecoration(
                    image: const DecorationImage(
                      image: AssetImage("assets/images/splash_img/logo.png"),
                      fit: BoxFit.contain,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              SizedBox(height: 50.h),
              CustomTextField(
                controller: emailController,
                hintText: "Email Id",
              ),
              SizedBox(height: 10.h),
              CustomTextField(
                controller: passwordController,
                hintText: "Password",
              ),
              SizedBox(height: 20.h),
              Text(
                "Forgot Password?",
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: customTextFieldTextColor,
                ),
              ),
              SizedBox(height: 20.h),
              BlocConsumer<LoginBloc, LoginState>(
                bloc: loginBloc,
                listener: (context, state) {
                  if (state.isSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Login Successful")),
                    );
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const DashboardScreen()),
                    );
                  } else if (state.errorMessage != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.errorMessage!)),
                    );
                  }
                },
                builder: (context, state) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 120),
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        backgroundColor: customTextFieldButtonColor,
                      ),
                      onPressed: state.isSubmitting
                          ? null
                          : () {
                        final email = emailController.text.trim();
                        final password = passwordController.text.trim();
                        if (email.isEmpty || password.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Email and Password required")),
                          );
                          return;
                        }

                        loginBloc.add(LoginSubmitted(email: email, password: password));
                      },
                      child: state.isSubmitting
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                        "Login",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
                      ),
                    ),
                  );
                },
              ),

              SizedBox(height: 20.h),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: customTextFieldBorderColor,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const RegisterScreen()),
                        );
                      },
                      child: Text(
                        " Register",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: customTextFieldButtonColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
