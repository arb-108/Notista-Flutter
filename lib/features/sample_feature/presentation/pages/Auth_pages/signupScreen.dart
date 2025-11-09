import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notista/core/routes/AppRoutes.dart';
import 'package:notista/core/utils/utils.dart';
import 'package:notista/features/sample_feature/presentation/bloc/Auth_bloc/auth_event.dart';
import 'package:notista/features/sample_feature/presentation/pages/Auth_pages/loginScreen.dart';

import '../../../../../core/utils/input_validator.dart';
import '../../bloc/Auth_bloc/auth_bloc.dart';
import '../../bloc/Auth_bloc/auth_state.dart';
import '../../widgets/Auth_widget/inputTextField.dart';

class signupScreen extends StatefulWidget {
  @override
  State<signupScreen> createState() => _signupScreenState();
}

class _signupScreenState extends State<signupScreen> {
  final ValueNotifier<bool> _isTermsAccepted = ValueNotifier(false);
  final _formkey = GlobalKey<FormState>();
  final firstnameController = TextEditingController();
  final firstnameFocusNode = FocusNode();
  final emailController = TextEditingController();
  final emailFocusNode = FocusNode();
  final passwordController = TextEditingController();
  final passwordFocusNode = FocusNode();
  final confirmpasswordController = TextEditingController();
  final confirmpasswordFocusNode = FocusNode();
  @override
  void dispose() {
    // TODO: implement dispose
    firstnameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmpasswordController.dispose();
    firstnameFocusNode.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    confirmpasswordFocusNode.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    print("whole build");

    bool _FormValidation() {
      final isvalid = _formkey.currentState!.validate();

        if (!_isTermsAccepted.value) {
          Utils.flushbarErrorMessage(
            "Please Accept the Terms and Conditions",
            context,
          );
          return false;
        }
      return isvalid;
    }

    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(50),
              topRight: Radius.circular(50),
            ),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Column(
                    children: [
                      Image.asset(
                        "assets/logo/main1.png",
                        height: 30,
                        fit: BoxFit.contain,
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Keep Your Notes Secure",
                        style: TextStyle(
                          fontSize: 11.5,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 40),
                // Email Field
                Form(
                  key: _formkey,
                  child: Column(
                    children: [
                      InputTextField(
                        validation: (value) =>
                            InputValidators.validateFirstName(value ?? ''),
                        controller: firstnameController,
                        focusNode: firstnameFocusNode,
                        keyboardinput: TextInputType.text,
                        label: "First Name",
                        icon: Icons.person_outline,
                        onsubmitted: (val) {
                          FocusScope.of(context).requestFocus(emailFocusNode);
                        },
                      ),
                      SizedBox(height: 20),
                      InputTextField(
                        validation: (value) =>
                            InputValidators.validateEmail(value ?? ''),
                        controller: emailController,
                        focusNode: emailFocusNode,
                        keyboardinput: TextInputType.emailAddress,
                        label: "Email",
                        icon: Icons.email_outlined,
                        onsubmitted: (val) {
                          FocusScope.of(
                            context,
                          ).requestFocus(passwordFocusNode);
                        },
                      ),
                      SizedBox(height: 20),
                      InputTextField(
                        validation: (value) =>
                            InputValidators.validatePassword(value ?? ''),
                        controller: passwordController,
                        focusNode: passwordFocusNode,
                        keyboardinput: TextInputType.text,
                        label: "Password",
                        icon: Icons.lock_outline,
                        isPassword: true,
                        onsubmitted: (val) {
                          FocusScope.of(
                            context,
                          ).requestFocus(confirmpasswordFocusNode);
                        },
                      ),
                      SizedBox(height: 20),
                      InputTextField(
                        validation: (value) =>
                            InputValidators.validateConfirmPassword(
                              value ?? '',
                              passwordController.text,
                            ),
                        controller: confirmpasswordController,
                        focusNode: confirmpasswordFocusNode,
                        keyboardinput: TextInputType.text,
                        label: "Confirm Password",
                        icon: Icons.lock_outline,
                        isPassword: true,
                        onsubmitted: (val) {
                          FocusScope.of(context).unfocus();
                        },
                      ),

                      const SizedBox(height: 25),
                      ValueListenableBuilder(
                        valueListenable: _isTermsAccepted,
                        builder: (context, value, child) {
                          print("checkbox build");
                          return Row(
                            children: [
                              Transform.translate(
                                offset: Offset(-2, 0),
                                child: Checkbox(
                                  value: value,
                                  onChanged: (newvalue) =>
                                      _isTermsAccepted.value =
                                          newvalue ?? false,
                                  activeColor: Colors.black,
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  visualDensity: VisualDensity(
                                    horizontal: -2,
                                    vertical: -4,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Text.rich(
                                  TextSpan(
                                    text: "I agree to the ",
                                    style: TextStyle(color: Colors.black),
                                    children: [
                                      TextSpan(
                                        text: "Terms & Conditions",
                                        style: TextStyle(
                                          color: Colors.black,
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 25),

                      // Login Button
                      SizedBox(
                        width: double.infinity,
                        child: BlocConsumer<AuthBloc, AuthState>(
                          listener: (context, state) {
                            if (state is AuthSuccess) {
                              firstnameController.clear();
                              emailController.clear();
                              passwordController.clear();
                              confirmpasswordController.clear();
                              _isTermsAccepted.value = false;
                              Utils.showSuccess(
                                "Register successful!",
                                context,
                              );
                              context.go(AppRoutes.loginScreen);
                            } else if (state is AuthFailure) {
                              Utils.flushbarErrorMessage(
                                state.message,
                                context,
                              );
                            }

                            // TODO: implement listener
                          },
                          builder: (context, state) {
                            return ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                padding: EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              onPressed: () {
                                if (_FormValidation()) {
                                  // Utils.showSuccess("Succeeded", context);
                                  print("1 step name:"+firstnameController.text+"----------------------------");
                                  context.read<AuthBloc>()..add(
                                    SignUpRequest(
                                      name: firstnameController.text,
                                      email: emailController.text,
                                      password: passwordController.text,
                                    ),
                                  );
                                }
                              },
                              child: (state is AuthLoading)
                                  ? Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            color: Colors.white,
                                            strokeWidth: 2,
                                          ),
                                        ),
                                        const SizedBox(width: 16),
                                        const Text(
                                          'Please Wait...',
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    )
                                  : (state is AuthSuccess)
                                  ? Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      mainAxisSize: MainAxisSize.min,
                                      children: const [
                                        Icon(Icons.check, color: Colors.white),
                                        SizedBox(width: 10),
                                        Text(
                                          'Success',
                                          style: TextStyle(
                                            fontSize: 18,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    )
                                  : Text(
                                      'Create Account',
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.white,
                                      ),
                                    ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                        side: BorderSide(color: Colors.black), // black border
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      context.go(AppRoutes.loginScreen);
                    },
                    child: Text(
                      'Go to Login',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                      ), // black text
                    ),
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
