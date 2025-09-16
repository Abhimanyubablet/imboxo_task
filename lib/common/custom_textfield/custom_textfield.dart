import 'package:flutter/material.dart';

import '../../utils/consts/colors/colors.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;

  const CustomTextField({
    Key? key,
    this.controller,
    required this.hintText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 30),
      child: TextField(
        controller: controller,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: customTextFieldTextColor,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: customTextFieldBorderColor,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          border: UnderlineInputBorder(
            borderSide: BorderSide(color: customTextFieldBorderColor),
          ),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: customTextFieldBorderColor),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: customTextFieldBorderColor, width: 1),
          ),
        ),
      ),
    );
  }
}


// import 'package:flutter/material.dart';
//
// import '../../utils/consts/colors/colors.dart';
//
// class CustomTextField extends StatelessWidget {
//   final TextEditingController? controller;
//   final String hintText;
//   final bool obscureText;
//   final ValueChanged<String>? onChanged;
//
//   const CustomTextField({
//     Key? key,
//     this.controller,
//     required this.hintText,
//     this.obscureText = false,
//     this.onChanged,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 30),
//       child: TextField(
//         controller: controller,
//         textAlign: TextAlign.center,
//         obscureText: obscureText,
//         style: TextStyle(
//           color: customTextFieldTextColor,
//           fontSize: 16,
//           fontWeight: FontWeight.w500,
//         ),
//         onChanged: onChanged, // ✅ Pass value back
//         decoration: InputDecoration(
//           hintText: hintText,
//           hintStyle: TextStyle(
//             color: customTextFieldBorderColor,
//             fontSize: 16,
//             fontWeight: FontWeight.w500,
//           ),
//           border: UnderlineInputBorder(
//             borderSide: BorderSide(color: customTextFieldBorderColor),
//           ),
//           enabledBorder: UnderlineInputBorder(
//             borderSide: BorderSide(color: customTextFieldBorderColor),
//           ),
//           focusedBorder: UnderlineInputBorder(
//             borderSide:
//             BorderSide(color: customTextFieldBorderColor, width: 1),
//           ),
//         ),
//       ),
//     );
//   }
// }
