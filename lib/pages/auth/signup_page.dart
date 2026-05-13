import 'package:flutter/material.dart';
import 'package:somali_electronic/utils/colors.dart';
import 'package:somali_electronic/widgets/custom_btn.dart';
import 'package:somali_electronic/widgets/custome_textfied.dart';
import 'package:somali_electronic/widgets/social_btn.dart';

import '../../utils/images.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Image.asset(Images.logo),
              const Text(
                'Create Account.',
                style: TextStyle(fontSize: 35, color: ColorPallete.whiteColor),
              ),
              const SizedBox(height: 50),
              const SocialBottom(
                label: 'Continue with Google',
                icon: Images.googleIcon,
              ),
              const SizedBox(height: 20),
              const SocialBottom(
                label: 'Continue with Facebook',
                icon: Images.facebookIcon,
                horuzontalPadding: 90,
              ),
              const SizedBox(height: 50),
              const CustomeTextfied(hintText: "Enter Full Name"),
              const SizedBox(height: 20),
              const CustomeTextfied(hintText: "Enter Email"),
              const SizedBox(height: 20),
              const CustomeTextfied(hintText: "Enter Password"),
              const SizedBox(height: 20),
              const CustomeTextfied(hintText: "Confirm Password"),
              const SizedBox(height: 20),
              CustomButtom(
                text: 'Create Account',
                onPressed: () {
                  // TODO: Implement Signup logic
                },
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already have an account? ',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 16,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'Sign In',
                      style: TextStyle(
                        color: ColorPallete.whiteColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
