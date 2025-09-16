

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:imboxo/features/auth/login/screen/login_screen.dart';

import '../../../../common/custom_textfield/custom_textfield.dart';
import '../../../../utils/consts/colors/colors.dart';
import '../bloc/sign_up_bloc.dart';
import '../services_controller/sign_up_controller.dart';

void safeAddEvent(SignUpBloc bloc, SignUpEvent event) {
  if (!bloc.isClosed) {
    bloc.add(event);
  } else {
    debugPrint("Tried to add event after bloc was closed: $event");
  }
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late final SignUpBloc signUpBloc;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
  TextEditingController();

  @override
  void initState() {
    super.initState();
    signUpBloc = SignUpBloc(SignUpController());
  }

  @override
  void dispose() {
    signUpBloc.close();
    nameController.dispose();
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpBloc, SignUpState>(
      bloc: signUpBloc,
      listener: (context, state) {
        if (state.isSuccess) {
          final otpController = TextEditingController();
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) {
              return AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                title: const Text("Verify Email"),
                content: TextField(
                  controller: otpController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Enter OTP",
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterScreen(),));},
                    child: const Text("Cancel"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      final otp = otpController.text.trim();
                      if (otp.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Please enter OTP")),
                        );
                        return;
                      }
                      safeAddEvent(
                        signUpBloc,
                        EmailOtpVerifySubmitted(
                          otp: int.parse(otp),
                        ),
                      );
                      Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterScreen(),));
                    },
                    child: const Text("Verify"),
                  ),

                ],
              );
            },
          );
        }

        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage!)),
          );
        }
        if (state.otpErrorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.otpErrorMessage!)),
          );
        }

        if (state.isOtpVerified) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Registration Successful")),
          );
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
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
              SizedBox(height: 10.h),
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
              SizedBox(height: 10.h),
              CustomTextField(hintText: "Name", controller: nameController),
              SizedBox(height: 10.h),
              CustomTextField(hintText: "User Name", controller: usernameController),
              SizedBox(height: 10.h),
              CustomTextField(hintText: "Email Id", controller: emailController),
              SizedBox(height: 10.h),
              CustomTextField(hintText: "Password", controller: passwordController),
              SizedBox(height: 10.h),
              CustomTextField(hintText: "Confirm Password", controller: confirmPasswordController),
              SizedBox(height: 20.h),

              BlocBuilder<SignUpBloc, SignUpState>(
                bloc: signUpBloc,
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
                        if (passwordController.text !=
                            confirmPasswordController.text) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                  "Password and Confirm Password do not match"),
                            ),
                          );
                          return;
                        }


                        safeAddEvent(
                          signUpBloc,
                          RegistrationSubmitted(
                            name: nameController.text,
                            username: usernameController.text,
                            email: emailController.text,
                            password: passwordController.text,
                          ),
                        );
                      },
                      child: Text(
                        "Register",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: customTextFieldTextColor,
                        ),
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
                      "Already have an account?",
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
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                      child: Text(
                        " Login",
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
