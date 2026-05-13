import 'package:flutter/material.dart';
import 'package:somali_electronic/pages/auth/forgot_password_page.dart';
import 'package:somali_electronic/pages/auth/signup_page.dart';
import 'package:somali_electronic/utils/colors.dart';
import 'package:somali_electronic/widgets/custom_btn.dart';
import 'package:somali_electronic/widgets/custome_textfied.dart';
import 'package:somali_electronic/widgets/social_btn.dart';

import '../../utils/images.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Image.asset(Images.logo),
              const Text(
                'Sign In.',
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
              const CustomeTextfied(hintText: "Enter Email or Phone"),
              const SizedBox(height: 20),
              const CustomeTextfied(hintText: "Enter Password"),
              const SizedBox(height: 20),
              CustomButtom(
                text: 'Sign In',
                onPressed: () {
                  // TODO: Implement Login logic
                },
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Don\'t have an account? ',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 16,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignUpPage(),
                        ),
                      );
                    },
                    child: const Text(
                      'Create Account',
                      style: TextStyle(
                        color: ColorPallete.whiteColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ForgotPasswordPage(),
                    ),
                  );
                },
                child: const Text(
                  'Forgot password?',
                  style: TextStyle(
                    color: ColorPallete.whiteColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
