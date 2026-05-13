import 'package:flutter/material.dart';
import 'package:somali_electronic/utils/colors.dart';
import 'package:somali_electronic/widgets/custom_btn.dart';
import 'package:somali_electronic/widgets/custome_textfied.dart';

import '../../utils/images.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: ColorPallete.whiteColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Image.asset(Images.logo),
              const Text(
                'Forgot Password?',
                style: TextStyle(fontSize: 35, color: ColorPallete.whiteColor),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  'Enter your email address and we\'ll send you a link to reset your password.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ),
              const SizedBox(height: 50),
              const CustomeTextfied(hintText: "Enter Email"),
              const SizedBox(height: 30),
              CustomButtom(
                text: 'Reset Password',
                onPressed: () {
                  // TODO: Implement Reset Password logic
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
