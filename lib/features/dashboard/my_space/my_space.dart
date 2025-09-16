import 'package:flutter/material.dart';
import 'package:imboxo/features/auth/login/screen/login_screen.dart';

import '../../../utils/consts/colors/colors.dart';

class MySpace extends StatefulWidget {
  const MySpace({super.key});

  @override
  State<MySpace> createState() => _MySpaceState();
}

class _MySpaceState extends State<MySpace> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackgroundThemColor,
      body: Center(
        child: Container(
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
            onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
            },
            child: Text(
              "Logout",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: customTextFieldTextColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
