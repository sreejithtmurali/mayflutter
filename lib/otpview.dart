import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class Otpview extends StatefulWidget {
  const Otpview({super.key});

  @override
  State<Otpview> createState() => _OtpviewState();
}

class _OtpviewState extends State<Otpview> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: MaterialPinField(
          length: 4,
          onCompleted: (pin){},
          // onChanged: (value) => print('Changed: $value'),
          theme: MaterialPinTheme(
            shape: MaterialPinShape.outlined,
            fillColor: Colors.white,
            cellSize: Size(56, 64),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),

    );
  }
}
