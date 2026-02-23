import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palma_store/core/app_images.dart';
import 'package:palma_store/core/theme/app_colors.dart';
import 'package:palma_store/core/theme/app_styles.dart';
import 'package:palma_store/core/widgets/custom_buttom.dart';
import 'package:palma_store/core/widgets/custom_row_data.dart';
import 'package:palma_store/feature/auth/cubit/appAuth/app_auth_cubit.dart';
import 'package:palma_store/feature/auth/presentation/screens/login_screen.dart';
import 'package:palma_store/feature/auth/presentation/screens/main_page.dart';

import '../../../../core/widgets/custom_text_field.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});
  final TextEditingController emailController = TextEditingController();
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppAuthCubit, AppAuthState>(
      listener: (context, state) {
        if (state is AppAuthSuccess) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => MainPage()),
          );
        }
        if (state is AppAuthError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errorMessage)));
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImages.patternBackground),

                fit: BoxFit.cover,
              ),
            ),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(top: 70, right: 30, left: 30),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: SizedBox(
                          width: 250,
                          height: 120,
                          child: Image(image: AssetImage(AppImages.logoGreen)),
                        ),
                      ),
                      SizedBox(height: 30),
                      Text("Sign Up ", style: AppStyles.textButtonGreen),
                      SizedBox(height: 10),
                      Text(
                        "Welcome to Palma Store!",
                        style: AppStyles.midHeadlineStyle,
                      ),
                      SizedBox(height: 30),
                      Text("Username", style: AppStyles.midHeadlineStyle),
                      CustomTextField(
                        hintText: " Enter your username",
                        controller: userNameController,
                        hintStyle: AppStyles.textField,
                        radius: 30,
                        fillColor: AppColors.white,
                        filled: true,
                        maxLines: 1,
                      ),
                      SizedBox(height: 10),
                      Text("Email", style: AppStyles.midHeadlineStyle),
                      CustomTextField(
                        hintText: " Enter your email",
                        controller: emailController,
                        hintStyle: AppStyles.textField,
                        radius: 30,
                        fillColor: AppColors.white,
                        filled: true,
                        maxLines: 1,
                      ),
                      SizedBox(height: 10),
                      Text("Password", style: AppStyles.midHeadlineStyle),
                      CustomTextField(
                        isPassword: true,
                        hintText: " Enter your Password",
                        hintStyle: AppStyles.textField,
                        controller: passwordController,
                        radius: 30,
                        fillColor: AppColors.white,
                        filled: true,
                        suffixIcon: Icons.visibility_off,
                        maxLines: 1,
                      ),
                      SizedBox(height: 60),
                      state is AppAuthLoading
                          ? Center(child: CircularProgressIndicator())
                          : CustomButton(
                              // onPressed: () async {
                              //   if (formKey.currentState!.validate()) {
                              //     UserModel? savedUser = await CacheUserRepo.getUser();
                              //     if (savedUser == null) {
                              //       // ignore: use_build_context_synchronously
                              //       ScaffoldMessenger.of(
                              //         // ignore: use_build_context_synchronously
                              //         context,
                              //       ).showSnackBar(
                              //         SnackBar(content: Text("User not found")),
                              //       );
                              //     }
                              //     if (emailController.text == savedUser!.email &&
                              //         passwordController.text == savedUser.password) {
                              //       // ignore: use_build_context_synchronously
                              //       Navigator.of(context).pushReplacement(
                              //         MaterialPageRoute(builder: (context) => MainPage()),
                              //       );
                              //       SharedPreferences prefs =
                              //           await SharedPreferences.getInstance();
                              //       prefs.setBool("login", true);
                              //     } else {
                              //       // ignore: use_build_context_synchronously
                              //       ScaffoldMessenger.of(context).showSnackBar(
                              //         SnackBar(
                              //           content: Text("Invalid email or password"),
                              //         ),
                              //       );
                              //     }
                              //   }
                              // },
                              text: "Sign Up",
                              radius: 30.0,
                              onPressed: () {
                                if (formKey.currentState!.validate()) {
                                  BlocProvider.of<AppAuthCubit>(context).signUp(
                                    email: emailController.text,
                                    password: passwordController.text,
                                    username: userNameController.text,
                                  );
                                }
                              },
                              color: AppColors.primaryGreen,
                              style: AppStyles.textButtonOffWhite,
                            ),
                      SizedBox(height: 10),
                      CustomRowData(
                        text: "Already have an account! ",
                        textButtom: "Sign in ",
                        screenName: LoginScreen(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
