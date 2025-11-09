import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notista/core/routes/AppRoutes.dart';
import 'package:notista/features/sample_feature/presentation/bloc/Auth_bloc/auth_event.dart';
import 'package:notista/features/sample_feature/presentation/pages/Auth_pages/signupScreen.dart';

import '../../../../../core/user/userCache.dart';
import '../../../../../core/utils/input_validator.dart';
import '../../../../../core/utils/utils.dart';
import '../../bloc/Auth_bloc/auth_bloc.dart';
import '../../bloc/Auth_bloc/auth_state.dart';
import '../../bloc/note_bloc/note_bloc.dart';
import '../../widgets/Auth_widget/inputTextField.dart';

class loginScreen extends StatefulWidget {
  @override
  State<loginScreen> createState() => _loginScreenState();
}

class _loginScreenState extends State<loginScreen> {
  final emailController = TextEditingController();

  final emailFocusNode = FocusNode();

  final passwordController = TextEditingController();

  final passwordFocusNode = FocusNode();
  final _formkey = GlobalKey<FormState>();
@override
  void dispose() {
    // TODO: implement dispose
  emailController.dispose();
  emailFocusNode.dispose();
  passwordController.dispose();
  passwordFocusNode.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    print("login build");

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
                Form(
                  key: _formkey,
                  child: Column(
                    children: [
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
                          FocusScope.of(context).unfocus();
                        },
                      ),
                      // Email Field
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          child: Text(
                            'Forgot Password?',
                            style: TextStyle(color: Colors.grey.shade500),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Login Button
                      SizedBox(
                        width: double.infinity,
                        child: BlocConsumer<AuthBloc, AuthState>(
                          listener: (context, state) {
                            if (state is AuthSuccess) {
                              Utils.showSuccess("Login successful!", context);
                              UserCache().setUser(state.user);
                              final noteBloc = context.read<NoteBloc>();
                              noteBloc.add(syncFromRemoteEvent(userid: state.user.uid));
                              context.go(AppRoutes.notesScreen);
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
                                if (_formkey.currentState!.validate()) {
                                  context.read<AuthBloc>()..add(
                                    LoginRequest(
                                      email: emailController.text,
                                      password: passwordController.text,
                                    ),
                                  );
                                } else {
                                  Utils.flushbarErrorMessage(
                                    "Not Validate",
                                    context,
                                  );
                                }
                              },
                              child: (state is AuthLoading)
                                  ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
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
                              ):(state is AuthSuccess)
                                  ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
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
                                      'LOGIN',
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
                      context.go(AppRoutes.signupScreen);
                    },
                    child: Text(
                      'Create Account',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                      ), // black text
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Divider(
                        thickness: 0.5,
                        indent: 60,
                        endIndent: 5,
                        color: Colors.grey,
                      ),
                    ),
                    Text(
                      "Or Sign in With",
                      style: TextStyle(color: Colors.grey),
                    ),
                    Flexible(
                      child: Divider(
                        thickness: 0.5,
                        indent: 5,
                        endIndent: 60,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: Image(
                          width: 30,
                          height: 30,
                          image: AssetImage("assets/logo/google.png"),
                        ),
                      ),
                    ),
                    SizedBox(width: 15),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: Image(
                          width: 30,
                          height: 30,
                          image: AssetImage("assets/logo/apple.png"),
                        ),
                      ),
                    ),
                  ],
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
